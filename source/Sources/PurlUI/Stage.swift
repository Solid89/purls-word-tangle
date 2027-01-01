#if canImport(SwiftUI)
import SwiftUI

/// The plain teal knit behind the intro screens: ONE picture, centre-cropped to the screen. It is never tiled and never stretched,
/// and the stitch size is fixed (the same points-per-pixel on every device). A bigger original can replace `n-knit.png` later;
/// only `pointsPerPixel` needs to change to keep the stitches the same size.
struct KnitBackground: View {
    /// Points per picture pixel. Fine stitches like the mockup. On screens bigger than the picture at this size (iPad) it grows just enough to cover, until the larger original arrives.
    static let pointsPerPixel: CGFloat = 0.5
    var body: some View {
        GeometryReader { geo in
            #if canImport(ImageIO)
            if let cg = PicCache.image("n-knit") {
                let iw = CGFloat(cg.width), ih = CGFloat(cg.height)
                let s = max(Self.pointsPerPixel, geo.size.width / iw, geo.size.height / ih)   // grow only if the screen is still bigger
                Image(decorative: cg, scale: 1).resizable().interpolation(.high)
                    .frame(width: iw * s, height: ih * s)
                    .position(x: geo.size.width / 2, y: geo.size.height / 2)
                    .frame(width: geo.size.width, height: geo.size.height).clipped()
            } else { Theme.deepTeal }
            #else
            Theme.deepTeal
            #endif
        }
        .ignoresSafeArea().accessibilityHidden(true)
    }
}

/// The layout of the intro screens, measured from Kelly's mockup. The centre column (placard, Purl, rug, WORD tiles, Play or the
/// loading bar) lives in a phone-shaped stage, 0.463 wide for every 1 tall, fitted into the safe area and centred, so it looks the same
/// on every device. The yarn is anchored to the real screen edges (partly cropped, like the mockup), so on an iPad it sits in the corners.
struct IntroLayout {
    let screen: CGSize, safe: EdgeInsets
    var sw: CGFloat { min(screen.width, safeHeight * 0.463) }          // stage width
    var safeHeight: CGFloat { screen.height - safe.top - safe.bottom }
    var ox: CGFloat { (screen.width - sw) / 2 }
    /// A point in the stage: x across the stage width (0-1), y down the safe height (0-1).
    func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: ox + x * sw, y: safe.top + y * safeHeight) }
}

struct Piece: Identifiable {
    enum Edge { case stage, left, right }
    let art: String, x: CGFloat, y: CGFloat, w: CGFloat, tilt: Double, edge: Edge, h: CGFloat?
    var id: String { "\(art)\(x)\(y)" }
    init(_ art: String, _ x: CGFloat, _ y: CGFloat, _ w: CGFloat, tilt: Double = 0, edge: Edge = .stage, h: CGFloat? = nil) {
        self.art = art; self.x = x; self.y = y; self.w = w; self.tilt = tilt; self.edge = edge; self.h = h
    }
}

extension IntroLayout {
    /// Yarn and trimmings at the screen edges. Nothing here sits on the placard, Purl, the WORD tiles or the bottom slot.
    static let edgePieces: [Piece] = [
        Piece("n-yarn-coral", 0.08, 0.325, 0.27, tilt: -8, edge: .left),
        Piece("n-yarn-purple", 0.06, 0.385, 0.27, tilt: 6, edge: .right),
        Piece("n-hooks", 0.86, 0.305, 0.19, tilt: 14),
        Piece("n-yarn-teal", 0.04, 0.585, 0.24, edge: .left),
        Piece("n-yarn-mustard", 0.03, 0.555, 0.22, tilt: -6, edge: .right),
        Piece("n-yarn-coral", 0.10, 0.045, 0.17, tilt: 12, edge: .left),
        Piece("n-flower", 0.09, 0.055, 0.17, edge: .right),
        Piece("n-strand-purple", 0.05, 0.735, 0.12, edge: .left),
        Piece("n-strand-coral", 0.02, 0.69, 0.30, edge: .right),
        Piece("n-sprig-a", 0.13, 0.925, 0.15, tilt: -10, edge: .left),
        Piece("n-heart", 0.09, 0.965, 0.09, tilt: -6, edge: .left),
        Piece("n-strand-coral", 0.16, 0.955, 0.30, edge: .right),
    ]
    /// The centre column: placard and title, the rug, Purl, and the four WORD tiles across the front of the rug.
    static let columnPieces: [Piece] = [
        Piece("n-cloud", 0.5, 0.155, 0.90, h: 0.90 / 1.72),
        Piece("n-title", 0.5, 0.16, 0.70),
        Piece("n-rug", 0.5, 0.485, 0.92, h: 0.92 * 0.62),
        Piece("n-purl", 0.47, 0.375, 0.47),
        Piece("n-tile-w", 0.245, 0.555, 0.17, tilt: -8),
        Piece("n-tile-o", 0.415, 0.563, 0.17, tilt: 5),
        Piece("n-tile-r", 0.585, 0.555, 0.17, tilt: -5),
        Piece("n-tile-d", 0.755, 0.563, 0.17, tilt: 8),
    ]
    func frame(_ p: Piece) -> (size: CGSize, at: CGPoint) {
        let w = p.w * sw
        let art = p.art
        let aspect: CGFloat = IntroLayout.aspects[art] ?? 1
        let h = p.h.map { $0 * sw } ?? w * aspect
        switch p.edge {
        case .stage: return (CGSize(width: w, height: h), pt(p.x, p.y))
        case .left: return (CGSize(width: w, height: h), CGPoint(x: p.x * sw, y: p.y * screen.height))
        case .right: return (CGSize(width: w, height: h), CGPoint(x: screen.width - p.x * sw, y: p.y * screen.height))
        }
    }
    /// Height / width of each picture (from the files), so they are never squashed.
    static let aspects: [String: CGFloat] = [
        "n-yarn-coral": 405.0 / 640, "n-yarn-purple": 640.0 / 598, "n-hooks": 640.0 / 474, "n-yarn-teal": 483.0 / 640,
        "n-yarn-mustard": 409.0 / 640, "n-flower": 519.0 / 640, "n-strand-purple": 640.0 / 238, "n-strand-coral": 303.0 / 640,
        "n-sprig-a": 606.0 / 640, "n-heart": 582.0 / 640, "n-title": 0.5, "n-purl": 1100.0 / 998,
        "n-tile-w": 591.0 / 640, "n-tile-o": 588.0 / 640, "n-tile-r": 589.0 / 640, "n-tile-d": 591.0 / 640,
    ]
}

/// The shared composition of the loading screen and the main page. `bottom` draws whatever sits low on the screen (the loading bar
/// and its words, or the Play button) and is told the layout so it can place itself.
struct IntroStage<Bottom: View>: View {
    @ViewBuilder var bottom: (IntroLayout) -> Bottom

    var body: some View {
        ZStack {
            KnitBackground()
            GeometryReader { geo in
                // the reader ignores the safe area, so its size is the whole screen and its insets say where the safe area is
                let lay = IntroLayout(screen: geo.size, safe: geo.safeAreaInsets)
                ZStack(alignment: .topLeading) {
                    ForEach(IntroLayout.edgePieces + IntroLayout.columnPieces) { p in
                        let f = lay.frame(p)
                        Pic(p.art, stretch: p.h != nil).frame(width: f.size.width, height: f.size.height)
                            .rotationEffect(.degrees(p.tilt))
                            .shadow(color: .black.opacity(0.35), radius: lay.sw * 0.014, y: lay.sw * 0.01)
                            .position(f.at)
                    }
                    bottom(lay)
                }
                .frame(width: lay.screen.width, height: lay.screen.height, alignment: .topLeading)
                .accessibilityElement(children: .contain)
            }
            .ignoresSafeArea()
            .overlay(alignment: .top) {
                // the placard's live name for VoiceOver (the lettering on it is Kelly's art)
                Color.clear.frame(height: 1).accessibilityElement().accessibilityLabel(S.title).accessibilityAddTraits(.isHeader)
            }
        }
    }
}

/// The big red Play button: Kelly's blank coral patch with her Play lettering on it. The label names it for VoiceOver.
struct PlayPatchButton: View {
    let lay: IntroLayout
    let action: () -> Void
    var body: some View {
        let w = lay.sw * 0.74
        Button(action: action) {
            ZStack {
                Pic("n-play-patch", stretch: true) { Capsule().fill(Theme.stitch) }
                Pic("n-play-word") { Text(S.play).font(.system(size: w * 0.14, weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream) }
                    .frame(width: w * 0.54, height: w / 3.1 * 0.7)
            }
            .frame(width: w, height: w / 3.1)
        }
        .buttonStyle(SquashStyle())
        .accessibilityLabel(S.play)
        .position(lay.pt(0.5, 0.80))
    }
}
#endif
