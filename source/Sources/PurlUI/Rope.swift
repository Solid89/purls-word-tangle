#if canImport(SwiftUI) && canImport(ImageIO)
import SwiftUI
import PurlCore
import ImageIO

/// Kelly's twisted-yarn rope art (eight colours), drawn along a path. Used for the bold thread when a level
/// has up to three rows; longer levels keep the thinner stitched thread so the board stays readable.
enum RopeArt {
    static let names = ["red", "teal", "purple", "gold", "pink", "green", "blue", "orange"]
    /// A rope is plain jute until its letter is given or its word is finished; then it is dyed in its group's colour.
    static let plain = 3, order = [0, 1, 2, 6, 4, 5, 7]
    static func dye(_ group: Int) -> Int { order[group % order.count] }
    @MainActor private static var cache: [String: CGImage] = [:]
    @MainActor static func image(_ hue: Int) -> CGImage? {
        let name = names[hue % names.count]
        if let c = cache[name] { return c }
        guard let url = Bundle.module.url(forResource: "rope-" + name, withExtension: "png"),
              let src = CGImageSourceCreateWithURL(url as CFURL, nil), let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { return nil }
        cache[name] = img
        return img
    }
}

extension RopeArt {
    static let parts = 24
    @MainActor private static var cuts: [Int: [CGImage]] = [:]
    /// The picture cut into short pieces, top to bottom: laid one after another they bend with the rope.
    @MainActor static func pieces(_ hue: Int) -> [CGImage] {
        if let c = cuts[hue] { return c }
        guard let cg = image(hue) else { return [] }
        let h = cg.height / parts
        let c = (0..<parts).compactMap { cg.cropping(to: CGRect(x: 0, y: $0 * h, width: cg.width, height: min(h + 2, cg.height - $0 * h))) }
        cuts[hue] = c; return c
    }
}

/// Every rope on the board, drawn together. The ends are held by their squares: when a square hops its ropes go with it, so an end
/// never shows. It redraws each frame only while something moves.
struct RopeBoard: View {
    let play: PlayModel, layout: BoardLayout
    private var wide: CGFloat { max(11, layout.tile * 0.3) }
    private var bleed: CGFloat { layout.tile * 1.3 }              // a loop over the first row, or under the last, reaches past the rows
    @State private var beading = false

    var body: some View {
        TimelineView(.animation(minimumInterval: nil, paused: !play.busy && !beading)) { tl in
            let now: Date = play.busy || beading ? tl.date : .distantFuture
            Canvas { ctx, _ in
                ctx.translateBy(x: bleed, y: bleed)
                for (x, k) in play.model.links.enumerated() where k.w < play.model.n {
                    draw(x, k, now, ctx)
                    if beading, play.bead?.rope == x { drawBead(now, ctx) }      // right after its own rope: a rope that crosses over that one crosses over the bead too
                }
            }
        }
        .padding(-bleed)
        .onChange(of: play.bead?.at) { _, at in
            guard at != nil else { return }; beading = true
            Task { @MainActor in try? await Task.sleep(nanoseconds: 2_300_000_000); beading = false }
        }
        .allowsHitTesting(false).accessibilityHidden(true)
    }

    private func ends(_ k: PurlCore.Link) -> (Cell, Cell) { (Cell(k.w, k.i), k.side ? Cell(k.w, k.j) : Cell(k.w + 1, k.j)) }
    private func spot(_ c: Cell, _ now: Date) -> CGPoint {
        let p = play.dancing(c, now); return CGPoint(x: layout.x(c.w, c.i) + CGFloat(p.x) * layout.tile, y: layout.y(c.w) + CGFloat(p.y) * layout.tile)
    }
    /// Matching letters in neighbouring rows are ALWAYS joined, from one square's middle to the other's, under the squares.
    private func curve(_ k: PurlCore.Link, _ now: Date) -> [CGPoint] {
        let (c, d) = ends(k); let a = spot(c, now), b = spot(d, now)
        let dy: CGFloat = k.side ? layout.tile * (k.w == 0 && layout.rows.count > 1 ? -1.05 : 1.05) : (b.y - a.y) / 2
        let p = CGPoint(x: a.x, y: a.y + dy), q = CGPoint(x: b.x, y: k.side ? b.y + dy : b.y - dy)
        return (0...40).map { n in
            let s = CGFloat(n) / 40, r = 1 - s, w0 = r * r * r, w1 = 3 * r * r * s, w2 = 3 * r * s * s, w3 = s * s * s
            return CGPoint(x: w0 * a.x + w1 * p.x + w2 * q.x + w3 * b.x, y: w0 * a.y + w1 * p.y + w2 * q.y + w3 * b.y)
        }
    }
    private func ease(_ t: Double) -> CGFloat { let u = min(1, max(0, t)); return CGFloat(u * u * (3 - 2 * u)) }

    private func draw(_ x: Int, _ k: PurlCore.Link, _ now: Date, _ ctx: GraphicsContext) {
        let born = play.arrivedAt.map { ease((now.timeIntervalSince($0) - TilePose.arrivalDelay(Cell(k.w, k.i)) - 0.26) / 0.32) } ?? 1
        guard born > 0 else { return }
        let dyed = Choreography.isDyed(play.puzzle, k), run = play.dyes[x]
        let wet: CGFloat = dyed ? (run.map { ease(now.timeIntervalSince($0.at) / Choreography.hop) } ?? 1) : 0
        let plain = RopeArt.pieces(RopeArt.plain), full = RopeArt.pieces(RopeArt.dye(play.model.hue[play.model.root(k.w, k.i)] ?? 0))
        guard let first = plain.first, full.count == plain.count else { return }
        let pts = curve(k, now); var along: [CGFloat] = [0]
        for n in 1..<pts.count { along.append(along[n - 1] + hypot(pts[n].x - pts[n - 1].x, pts[n].y - pts[n - 1].y)) }
        let total = max(1, along.last ?? 1), step = wide * CGFloat(first.height - 2) / CGFloat(first.width)
        func at(_ d: CGFloat) -> CGPoint {
            let n = max(1, along.firstIndex { $0 >= d } ?? pts.count - 1), len = max(0.001, along[n] - along[n - 1]), u = min(1, max(0, (d - along[n - 1]) / len))
            return CGPoint(x: pts[n - 1].x + (pts[n].x - pts[n - 1].x) * u, y: pts[n - 1].y + (pts[n].y - pts[n - 1].y) * u)
        }
        var shade = Path(); shade.move(to: pts[0]); var d: CGFloat = 0
        while d < total * born { d = min(total * born, d + step * 2); shade.addLine(to: at(d)) }
        ctx.stroke(shade.offsetBy(dx: 0, dy: wide * 0.2), with: .color(Color(red: 0.27, green: 0.12, blue: 0.02).opacity(0.22)), lineWidth: wide * 1.04)
        ctx.stroke(shade.offsetBy(dx: 0, dy: wide * 0.28), with: .color(Color(red: 0.27, green: 0.12, blue: 0.02).opacity(0.2)), lineWidth: wide * 0.8)
        d = 0; var n = 0
        while d < total * born {
            let a = at(d), b = at(min(total, d + step)), m = (d + step / 2) / total
            let on = (run?.back ?? false) ? m > 1 - wet : m < wet
            var c = ctx; c.translateBy(x: a.x, y: a.y); c.rotate(by: .radians(Double(atan2(b.y - a.y, b.x - a.x)) - .pi / 2))      // the picture points down its own y axis
            c.draw(Image(decorative: (on ? full : plain)[n % plain.count], scale: 1), in: CGRect(x: -wide / 2, y: 0, width: wide, height: step * 1.12))
            d += step; n += 1
        }
    }

    private func drawBead(_ now: Date, _ ctx: GraphicsContext) {
        guard let b = play.bead, b.rope < play.model.links.count else { return }
        let u = now.timeIntervalSince(b.at) / 2.2; guard u > 0, u < 1 else { return }
        let k = play.model.links[b.rope], e = ease(u), s = 0.2 + 0.6 * (b.up ? 1 - e : e), pts = curve(k, now), p = pts[min(40, Int(s * 40))], q = pts[min(40, Int(s * 40) + 1)], f = s * 40 - CGFloat(Int(s * 40))
        let z = wide * 0.95 * min(1, CGFloat(min(u, 1 - u)) * 12), c = CGPoint(x: p.x + (q.x - p.x) * f, y: p.y + (q.y - p.y) * f)
        let hue = Yarn.colour(RopeArt.dye(play.model.hue[play.model.root(k.w, k.i)] ?? 0))
        ctx.fill(Path(ellipseIn: CGRect(x: c.x - z / 2, y: c.y - z / 2, width: z, height: z)), with: .radialGradient(Gradient(stops: [.init(color: .white, location: 0.05), .init(color: hue, location: 0.45), .init(color: hue, location: 0.75), .init(color: Color(red: 0.24, green: 0.08, blue: 0.02), location: 1)]), center: CGPoint(x: c.x - z * 0.16, y: c.y - z * 0.2), startRadius: 0, endRadius: z * 0.75))
    }
}

/// Where every square is on the screen, so a star letter can fly from a word down to the bonus word.
struct TileSpots: PreferenceKey {
    static let defaultValue: [Cell: Anchor<CGRect>] = [:]
    static func reduce(value: inout [Cell: Anchor<CGRect>], nextValue: () -> [Cell: Anchor<CGRect>]) { value.merge(nextValue()) { $1 } }
}

/// The star letters on their way to the bonus word.
struct StarFlights: View {
    let play: PlayModel, spots: [Cell: Anchor<CGRect>]
    var body: some View {
        GeometryReader { g in
            if play.busy && !play.flights.isEmpty {
                TimelineView(.animation) { tl in ZStack(alignment: .topLeading) { ForEach(play.flights) { f in star(f, g, tl.date) } }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading) }
            }
        }
        .allowsHitTesting(false).accessibilityHidden(true)
    }
    @ViewBuilder private func star(_ f: PlayModel.Flight, _ g: GeometryProxy, _ now: Date) -> some View {
        let u = now.timeIntervalSince(f.at) / 0.8
        if u > 0, u < 1, let a = spots[f.from].map({ g[$0] }), let b = spots[f.to].map({ g[$0] }) {
            let s = CGFloat(u), z = a.width * 0.74, arc = sin(s * .pi)
            ZStack { Pic("p-bigstar").frame(width: z, height: z); Text(String(f.letter)).font(.system(size: z * 0.44, weight: .heavy, design: .rounded)).foregroundStyle(Ink.brown) }
                .rotationEffect(.degrees(u * 360)).scaleEffect(1 + arc * 0.35 - s * 0.25)
                .position(x: a.midX + (b.midX - a.midX) * s + arc * z * 0.9, y: a.midY + (b.midY - a.midY) * s * s - arc * z * 0.6)
        }
    }
}
#endif
