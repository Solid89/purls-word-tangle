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
    /// The centre column: the felt placard (drawn separately, with live lettering), the rug, Purl and the WORD tiles.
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
        "h-plate": 470.0 / 648, "h-cat": 646.0 / 624, "h-rug": 299.0 / 683, "h-tiles": 315.0 / 675,
        "h-ball-coral": 288.0 / 181, "h-ball-mustard": 218.0 / 137, "h-ball-teal": 312.0 / 167, "h-ball-orange": 131.0 / 152,
        "h-leaf": 66.0 / 67, "h-heart-c1": 50.0 / 52, "h-heart-c2": 62.0 / 66, "h-heart-o1": 62.0 / 63, "h-heart-o2": 55.0 / 58,
        "h-fl1": 37.0 / 38, "h-fl2": 44.0 / 45, "h-fl3": 48.0 / 50, "h-fl4": 44.0 / 45, "h-fl5": 42.0 / 42, "h-fl6": 44.0 / 45, "h-fl7": 39.0 / 40,
        "h-tray": 84.0 / 655, "h-yarn": 124.0 / 181,
    ]
}

/// Kelly's blank felt placard with the title as LIVE text on it (so it can change and be translated), plus her leaf, yarn ball and
/// swirl laid back where they were on her art.
struct PlacardView: View {
    let width: CGFloat
    var body: some View {
        let pw = width, ph = width * 470.0 / 648
        let ink = Color(red: 0.106, green: 0.522, blue: 0.49)
        ZStack(alignment: .topLeading) {
            Pic("h-plate", stretch: true).frame(width: pw, height: ph)
            Pic("h-deco-leaf").frame(width: pw * 0.145, height: pw * 0.145 * 118 / 94).offset(x: pw * 0.069, y: ph * 0.577)
            Pic("h-deco-ball").frame(width: pw * 0.164, height: pw * 0.164 * 99 / 106).offset(x: pw * 0.74, y: ph * 0.245)
            Pic("h-deco-swirl").frame(width: pw * 0.614, height: pw * 0.614 * 141 / 398).offset(x: pw * 0.279, y: ph * 0.634)
            Group {
                Text(S.titleA).font(.system(size: pw * 0.185, weight: .heavy, design: .rounded)).italic().foregroundStyle(ink)
                    .minimumScaleFactor(0.5).lineLimit(1).frame(width: pw * 0.62, height: pw * 0.185).rotationEffect(.degrees(-3))
                    .offset(x: pw * 0.17, y: pw * 0.105)
                HStack(spacing: 0) {
                    ForEach(Array(S.titleB.enumerated()), id: \.offset) { i, ch in
                        if i > 0 { Spacer(minLength: 0) }
                        Text(String(ch)).foregroundStyle([Color(red: 0.878, green: 0.392, blue: 0.118), Color(red: 0.898, green: 0.631, blue: 0.125),
                                                           Color(red: 0.933, green: 0.478, blue: 0.424), Color(red: 0.094, green: 0.541, blue: 0.502)][i % 4])
                    }
                }
                .font(.system(size: pw * 0.215, weight: .heavy, design: .rounded)).lineLimit(1).minimumScaleFactor(0.6).frame(width: pw * 0.72, height: pw * 0.25)
                .offset(x: pw * 0.13, y: pw * 0.295)
                Text(S.titleC).font(.system(size: pw * 0.125, weight: .heavy, design: .rounded)).tracking(pw * 0.006).foregroundStyle(ink)
                    .minimumScaleFactor(0.5).lineLimit(1).frame(width: pw * 0.44, height: pw * 0.125).offset(x: pw * 0.25, y: pw * 0.52)
            }
            .shadow(color: Color(red: 0.24, green: 0.12, blue: 0.04).opacity(0.28), radius: 0, y: pw * 0.008)
        }
        .frame(width: pw, height: ph, alignment: .topLeading)
        .accessibilityElement(children: .ignore).accessibilityLabel(S.title).accessibilityAddTraits(.isHeader)
    }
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
                    ForEach(IntroLayout.edgePieces) { p in piece(p, lay) }
                    let pf = lay.frame(IntroLayout.plate)
                    PlacardView(width: pf.size.width).shadow(color: .black.opacity(0.55), radius: lay.sw * 0.018, y: lay.sw * 0.014).position(pf.at)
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
    var body: some View {
        let w = lay.sw * 0.74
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
        .position(lay.pt(0.5, 0.878))
    }
}
#endif
