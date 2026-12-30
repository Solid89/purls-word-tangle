#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The quilt: seven patches joined by a stitched path with a button at each patch. Locked patches stay visible,
/// with a padlock and what opens them; shape and text say so, not colour alone.
struct MapView: View {
    @Environment(AppModel.self) private var app
    private let content = Content.shared
    /// Where each world's patch sits on the quilt (fractions of its width and height), in play order along the path.
    private let spots: [CGPoint] = [
        CGPoint(x: 0.22, y: 0.86), CGPoint(x: 0.24, y: 0.58), CGPoint(x: 0.27, y: 0.30),
        CGPoint(x: 0.60, y: 0.20), CGPoint(x: 0.52, y: 0.50), CGPoint(x: 0.74, y: 0.74), CGPoint(x: 0.78, y: 0.40),
    ]
    private let colours = ["pink", "gold", "green", "purple", "blue", "teal", "pink"]   // six patch colours for seven worlds
    private let tints: [Color] = [
        Color(red: 0.90, green: 0.35, blue: 0.30), Color(red: 0.55, green: 0.40, blue: 0.20), Color(red: 0.93, green: 0.45, blue: 0.62),
        Color(red: 0.55, green: 0.40, blue: 0.75), Color(red: 0.35, green: 0.65, blue: 0.85), Color(red: 0.75, green: 0.55, blue: 0.20), Color(red: 0.35, green: 0.40, blue: 0.65),
    ]

    var body: some View {
        ZStack {
            Theme.deepTeal.ignoresSafeArea()
            VStack(spacing: 10) {
                HStack {
                    Button { app.back() } label: { Image(systemName: "chevron.left").font(.title2.bold()).frame(width: 44, height: 44) }
                        .buttonStyle(SquashStyle()).accessibilityLabel(S.back)
                    Text(S.map).font(.system(.title2, design: .rounded, weight: .heavy)).foregroundStyle(Color.white)
                        .shadow(color: Color(red: 0.25, green: 0.08, blue: 0.35), radius: 1.5, x: 0, y: 1)     // dark purple edge: readable on the ribbon
                        .padding(.horizontal, 40).frame(maxWidth: .infinity, minHeight: 56)
                        .background(Pic("map-ribbon") { Capsule().fill(Theme.stitch) })
                        .frame(maxWidth: 360)
                        .frame(maxWidth: .infinity)
                    Color.clear.frame(width: 44, height: 44)
                }
                .foregroundStyle(Theme.cream)
                GeometryReader { geo in quilt(geo.size) }
                    .padding(.horizontal, 10).padding(.bottom, 10)
            }
            .frame(maxWidth: 820)
        }
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }

    func at(_ i: Int, _ s: CGSize) -> CGPoint { CGPoint(x: spots[i].x * s.width, y: spots[i].y * s.height) }

    func quilt(_ s: CGSize) -> some View {
        let count = min(content.worlds.count, spots.count)
        let patch = min(s.width * 0.40, s.height * 0.22)
        return ZStack {
            Pic("map-board", stretch: true) {
                ZStack {
                    RoundedRectangle(cornerRadius: 28).fill(Theme.cream)
                    RoundedRectangle(cornerRadius: 22).stroke(Theme.stitch.opacity(0.7), style: StrokeStyle(lineWidth: 2, dash: [7, 5])).padding(8)
                }
            }
            .frame(width: s.width, height: s.height)
            // the stitched path, patch to patch: Drizzle's felt strip tiled along each link, a button at the middle of each
            if PicCache.has("path-tile") {
                ForEach(1..<max(count, 1), id: \.self) { i in
                    PathStrip(from: at(i - 1, s), to: at(i, s), width: min(s.width * 0.05, 24)).frame(width: s.width, height: s.height)
                }
            } else {
                Path { p in
                    for i in 0..<count { i == 0 ? p.move(to: at(0, s)) : p.addLine(to: at(i, s)) }
                }
                .stroke(Theme.stitch, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round, dash: [9, 7]))
            }
            ForEach(1..<max(count, 1), id: \.self) { i in
                Pic("path-button") { Circle().fill(Theme.gold).overlay(Circle().stroke(Theme.ink.opacity(0.5), lineWidth: 1.5)) }
                    .frame(width: min(s.width * 0.07, 34), height: min(s.width * 0.07, 34))
                    .position(x: (at(i, s).x + at(i - 1, s).x) / 2, y: (at(i, s).y + at(i - 1, s).y) / 2)
            }
            ForEach(0..<count, id: \.self) { i in patchView(i, size: patch).position(at(i, s)) }
        }
        .frame(width: s.width, height: s.height)
    }

    func patchView(_ i: Int, size: CGFloat) -> some View {
        let w = content.worlds[i], open = app.profile.isOpen(world: i)
        let here = open && app.profile.prog[i] < 20 && (i == 0 || app.profile.prog[i - 1] >= 10)
        return Button { if open { app.go(.world(i)) } } label: {
            ZStack {
                Pic(open ? "patch-" + colours[i % colours.count] : "patch-locked") {
                    ZStack {
                        RoundedRectangle(cornerRadius: 26).fill(open ? tints[i % tints.count] : Theme.deepTeal)
                        RoundedRectangle(cornerRadius: 20).stroke(Theme.cream.opacity(0.8), style: StrokeStyle(lineWidth: 2, dash: [6, 4])).padding(6)
                    }
                }
                VStack(spacing: 3) {
                    if open { Pic(here ? "node-current" : "node-done") { Image(systemName: here ? "arrow.triangle.turn.up.right.circle.fill" : "checkmark.seal.fill").font(.system(size: size * 0.2, weight: .bold)) }
                        .frame(width: size * 0.22, height: size * 0.22) }
                    else if !PicCache.has("patch-locked") { Image(systemName: "lock.fill").font(.system(size: size * 0.24, weight: .bold)) }
                    else { Spacer().frame(height: size * 0.2) }          // the padlock is in the art
                    Text(w.name).font(.system(.footnote, design: .rounded, weight: .heavy)).multilineTextAlignment(.center).lineLimit(2).minimumScaleFactor(0.7)
                    Text(open ? "\(app.profile.prog[i])/20  ·  \(S.starsOf(app.profile.stars(world: i)))" : S.locked)
                        .font(.system(.caption2, design: .rounded, weight: .semibold)).lineLimit(1).minimumScaleFactor(0.6)
                }
                .padding(8)
                .frame(maxHeight: .infinity, alignment: .center)
                .foregroundStyle(Theme.cream)
                .shadow(color: Theme.ink, radius: 1.5, x: 0, y: 1)                    // a dark edge keeps cream text readable on any patch
                .opacity(open ? 1 : 0)                                                 // a closed patch shows its padlock; its label goes below it
            }
            .overlay(alignment: .bottom) {
                if !open {
                    VStack(spacing: 0) {
                        Text(w.name).font(.system(.footnote, design: .rounded, weight: .heavy)).lineLimit(1).minimumScaleFactor(0.7)
                        Text(S.locked).font(.system(.caption2, design: .rounded, weight: .semibold))
                    }
                    .foregroundStyle(Theme.ink).offset(y: 32)                             // dark on the cream board, clear of the padlock
                }
            }
            .frame(width: size, height: size * 0.78)
        }
        .buttonStyle(SquashStyle())
        .disabled(!open)
        .accessibilityLabel(open ? "\(w.name), \(app.profile.prog[i]) of 20 levels" : "\(w.name), \(S.locked): \(S.finishToOpen(10, content.worlds[max(0, i - 1)].name))")
    }
}

/// One link of the path: the felt strip, repeated in whole stitch lengths from one patch to the next at any angle.
struct PathStrip: View {
    let from: CGPoint, to: CGPoint, width: CGFloat
    var body: some View {
        #if canImport(ImageIO)
        Canvas { ctx, _ in
            guard let cg = PicCache.image("path-tile") else { return }
            let len = hypot(to.x - from.x, to.y - from.y), ang = atan2(to.y - from.y, to.x - from.x)
            let w = width * CGFloat(cg.width) / CGFloat(cg.height)
            var c = ctx
            c.translateBy(x: from.x, y: from.y)
            c.rotate(by: .radians(ang))
            c.clip(to: Path(CGRect(x: 0, y: -width / 2, width: len, height: width)))
            let img = Image(decorative: cg, scale: 1)
            var x: CGFloat = 0
            while x < len { c.draw(img, in: CGRect(x: x, y: -width / 2, width: w + 0.5, height: width)); x += w }
        }
        .allowsHitTesting(false)
        #endif
    }
}
#endif
