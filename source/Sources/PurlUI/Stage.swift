#if canImport(SwiftUI)
import SwiftUI

/// The knit behind the intro screens: Kelly's picture, with her horizontal seam kept as the floor line. The stitches are ALWAYS the same
/// small size (`pointsPerPixel`), on every device. Where a screen is bigger than her picture, the knit carries on past her edges:
/// the big file is her picture with the same stitches continued on all four sides. The seam is placed at `seamY` (just behind the rug).
struct KnitBackground: View {
    static let pointsPerPixel: CGFloat = 0.74
    static let pictureSize = CGSize(width: 2400, height: 2452)
    static let seamRow: CGFloat = 1367
    let screen: CGSize, seamY: CGFloat
    var body: some View {
        #if canImport(ImageIO)
        if let cg = PicCache.image("h-knit-big") {
            let k = Self.pointsPerPixel
            Image(decorative: cg, scale: 1).resizable().interpolation(.high)
                .frame(width: Self.pictureSize.width * k, height: Self.pictureSize.height * k)
                .position(x: screen.width / 2, y: seamY - Self.seamRow * k + Self.pictureSize.height * k / 2)
                .frame(width: screen.width, height: screen.height).clipped().accessibilityHidden(true)
        } else { Theme.deepTeal }
        #else
        Theme.deepTeal
        #endif
    }
}

/// The layout of the intro screens, measured from Kelly's mockup. The centre column (placard, Purl, rug, WORD tiles, Play or the
/// loading bar) lives in a phone-shaped stage, 0.463 wide for every 1 tall, fitted into the safe area and centred, so it looks the same
/// on every device. The yarn is anchored to the real screen edges (partly cropped, like the mockup), so on an iPad it sits in the corners.
struct IntroLayout {
    let screen: CGSize, safe: EdgeInsets
    var sw: CGFloat { min(screen.width, safeHeight * 0.463) }          // stage width
    var safeHeight: CGFloat { screen.height - safe.top - safe.bottom }
    /// Where the knit's floor seam sits: just behind the rug.
    var seamY: CGFloat { safe.top + 0.565 * safeHeight }
    var ox: CGFloat { (screen.width - sw) / 2 }
    /// A point in the stage: x across the stage width (0-1), y down the safe height (0-1).
    func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: ox + x * sw, y: safe.top + y * safeHeight) }
}

struct Piece: Identifiable {
    enum Edge { case stage, left, right }
    let art: String, x: CGFloat, y: CGFloat, w: CGFloat, tilt: Double, edge: Edge
    var id: String { "\(art)\(x)\(y)\(edge)" }
    init(_ art: String, _ edge: Edge, _ x: CGFloat, _ y: CGFloat, _ w: CGFloat, tilt: Double = 0) {
        self.art = art; self.x = x; self.y = y; self.w = w; self.tilt = tilt; self.edge = edge
    }
}

extension IntroLayout {
    /// Yarn and trimmings at the screen edges (partly cropped, like the mockup). Same numbers as the web game (front.js).
    static let edgePieces: [Piece] = [
        Piece("h-ball-coral", .left, 0.10, 0.088, 0.27), Piece("h-ball-mustard", .right, 0.10, 0.080, 0.23),
        Piece("h-ball-teal", .left, 0.08, 0.735, 0.26), Piece("h-ball-orange", .right, 0.07, 0.815, 0.21),
        Piece("h-leaf", .right, 0.21, 0.135, 0.11, tilt: 20), Piece("h-heart-c1", .right, 0.13, 0.20, 0.09, tilt: 12),
        Piece("h-heart-c2", .left, 0.09, 0.385, 0.10, tilt: -12), Piece("h-heart-o1", .right, 0.07, 0.44, 0.10, tilt: 10),
        Piece("h-fl1", .left, 0.30, 0.185, 0.075), Piece("h-fl2", .left, 0.07, 0.31, 0.09), Piece("h-fl3", .right, 0.07, 0.33, 0.10),
        Piece("h-fl4", .left, 0.13, 0.56, 0.09), Piece("h-fl5", .right, 0.09, 0.58, 0.085), Piece("h-fl6", .right, 0.08, 0.95, 0.09),
        Piece("h-fl7", .left, 0.08, 0.96, 0.08), Piece("h-heart-o2", .right, 0.13, 0.755, 0.10, tilt: -6),
    ]
    /// The centre column: the rug, Purl and the WORD tiles (the placard with Kelly's title art is drawn just before them).
    static let columnPieces: [Piece] = [
        Piece("h-rug", .stage, 0.5, 0.585, 0.98), Piece("h-cat", .stage, 0.47, 0.46, 0.60), Piece("h-tiles", .stage, 0.5, 0.685, 0.93),
    ]
    static let plate = Piece("h-plate", .stage, 0.5, 0.165, 0.92)
    func frame(_ p: Piece) -> (size: CGSize, at: CGPoint) {
        let w = p.w * sw
        let h = w * (IntroLayout.aspects[p.art] ?? 1)
        switch p.edge {
        case .stage: return (CGSize(width: w, height: h), pt(p.x, p.y))
        case .left: return (CGSize(width: w, height: h), CGPoint(x: p.x * sw, y: p.y * screen.height))
        case .right: return (CGSize(width: w, height: h), CGPoint(x: screen.width - p.x * sw, y: p.y * screen.height))
        }
    }
    /// Height / width of each picture (from the files), so they are never squashed.
    static let aspects: [String: CGFloat] = [
        "h-plate": 453.0 / 631, "h-cat": 646.0 / 624, "h-rug": 299.0 / 683, "h-tiles": 315.0 / 675,
        "h-ball-coral": 288.0 / 181, "h-ball-mustard": 218.0 / 137, "h-ball-teal": 312.0 / 167, "h-ball-orange": 131.0 / 152,
        "h-leaf": 66.0 / 67, "h-heart-c1": 50.0 / 52, "h-heart-c2": 62.0 / 66, "h-heart-o1": 62.0 / 63, "h-heart-o2": 55.0 / 58,
        "h-fl1": 37.0 / 38, "h-fl2": 44.0 / 45, "h-fl3": 48.0 / 50, "h-fl4": 44.0 / 45, "h-fl5": 42.0 / 42, "h-fl6": 44.0 / 45, "h-fl7": 39.0 / 40,
        "h-tray": 84.0 / 655, "h-yarn": 124.0 / 181,
    ]
}

/// The shared composition of the loading screen and the main page. `bottom` draws whatever sits low on the screen (the loading bar
/// and its words, or the Play button) and is told the layout so it can place itself.
struct IntroStage<Bottom: View>: View {
    @ViewBuilder var bottom: (IntroLayout) -> Bottom

    var body: some View {
        ZStack {
            Theme.deepTeal.ignoresSafeArea()
            GeometryReader { geo in
                // the reader ignores the safe area, so its size is the whole screen and its insets say where the safe area is
                let lay = IntroLayout(screen: geo.size, safe: geo.safeAreaInsets)
                ZStack(alignment: .topLeading) {
                    KnitBackground(screen: lay.screen, seamY: lay.seamY)
                    ForEach(IntroLayout.edgePieces) { p in piece(p, lay) }
                    piece(IntroLayout.plate, lay).accessibilityElement().accessibilityLabel(S.title).accessibilityAddTraits(.isHeader)
                    ForEach(IntroLayout.columnPieces) { p in piece(p, lay) }
                    bottom(lay)
                }
                .frame(width: lay.screen.width, height: lay.screen.height, alignment: .topLeading)
                .accessibilityElement(children: .contain)
            }
            .ignoresSafeArea()
        }
    }

    private func piece(_ p: Piece, _ lay: IntroLayout) -> some View {
        let f = lay.frame(p)
        return Pic(p.art, stretch: true).frame(width: f.size.width, height: f.size.height)
            .rotationEffect(.degrees(p.tilt))
            .shadow(color: .black.opacity(0.55), radius: lay.sw * 0.018, y: lay.sw * 0.014)
            .position(f.at)
    }
}

/// The big red Play button: Kelly's blank coral patch with LIVE "Play" lettering on it (and a triangle). The label names it for VoiceOver.
struct PlayPatchButton: View {
    let lay: IntroLayout
    let action: () -> Void
    @State private var popped = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    var body: some View {
        let w = lay.sw * 0.74
        ZStack {
            if !reduceMotion { PlaySplash(go: popped, size: lay.sw).position(lay.pt(0.5, 0.878)) }
            button(w)
        }
        .onAppear { withAnimation(.interpolatingSpring(stiffness: 190, damping: 11)) { popped = true } }
    }

    private func button(_ w: CGFloat) -> some View {
        Button(action: action) {
            ZStack {
                Pic("n-play-patch", stretch: true) { Capsule().fill(Theme.stitch) }
                HStack(spacing: w * 0.03) {
                    Image(systemName: "play.fill").font(.system(size: w * 0.12, weight: .heavy))
                    Text(S.play).font(.system(size: w * 0.17, weight: .heavy, design: .rounded))
                }
                .foregroundStyle(Theme.cream).shadow(color: Color(red: 0.35, green: 0.08, blue: 0.04).opacity(0.45), radius: 0, y: w * 0.012)
            }
            .frame(width: w, height: w / 3.1)
        }
        .buttonStyle(SquashStyle())
        .accessibilityLabel(S.play)
        .scaleEffect(popped || reduceMotion ? 1 : 0.35).opacity(popped || reduceMotion ? 1 : 0)
        .position(lay.pt(0.5, 0.878))
    }
}

/// The splash when Play pops in: an orange ring and a burst of coloured yarn dots that fly out from behind the button and fade.
/// Warm colours only (never a whitish flash), drawn behind the button.
struct PlaySplash: View {
    let go: Bool, size: CGFloat
    @State private var t: CGFloat = 0
    private let colors: [Color] = [Color(red: 0.94, green: 0.54, blue: 0.24), Color(red: 0.91, green: 0.66, blue: 0.22), Color(red: 0.89, green: 0.38, blue: 0.29), Color(red: 0.18, green: 0.56, blue: 0.58), Color(red: 0.96, green: 0.77, blue: 0.33)]
    private var ringScale: CGFloat { 0.8 + 2.2 * t }
    private var ringOpacity: Double { Double(1 - t) * 0.95 }
    private func dot(_ k: Int) -> some View {
        let a: Double = (Double(k) * 360.0 / 14.0 + 8.0) * Double.pi / 180.0
        let r: CGFloat = size * (0.12 + 0.34 * t)
        let d: CGFloat = size * 0.065
        let dx: CGFloat = CGFloat(cos(a)) * r
        let dy: CGFloat = CGFloat(sin(a)) * r
        let op: Double = t < 0.6 ? 1.0 : Double((1 - t) / 0.4)
        return Circle().fill(colors[k % colors.count]).frame(width: d, height: d)
            .scaleEffect(1.1 - 0.8 * t).offset(x: dx, y: dy).opacity(op)
    }
    var body: some View {
        ZStack {
            Capsule().stroke(Color(red: 0.94, green: 0.54, blue: 0.24), lineWidth: size * 0.012)
                .frame(width: size * 0.3, height: size * 0.1).scaleEffect(ringScale).opacity(ringOpacity)
            ForEach(0..<14, id: \.self) { k in dot(k) }
        }
        .allowsHitTesting(false)
        .onChange(of: go) { _, now in if now { withAnimation(.easeOut(duration: 0.9)) { t = 1 } } }
    }
}
#endif
