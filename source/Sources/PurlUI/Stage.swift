#if canImport(SwiftUI)
import SwiftUI

/// The plain teal knit behind the intro screens: ONE picture, centre-cropped to the screen. It is never tiled and never stretched,
/// and the stitch size is fixed (the same points-per-pixel on every device). A bigger original can replace `n-knit.png` later;
/// only `pointsPerPixel` needs to change to keep the stitches the same size.
struct KnitBackground: View {
    /// Points per picture pixel. Picked so the current 1086 x 1448 picture covers an iPad in either direction.
    static let pointsPerPixel: CGFloat = 1.3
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

/// One placed picture in the corner decoration: where (fractions of the safe screen, centre of the picture), how big (a fraction of
/// the shorter side), and a tilt. Everything is anchored to the screen, so it moves to the right corner on every device.
struct Decor: Identifiable {
    let art: String, x: CGFloat, y: CGFloat, size: CGFloat, tilt: Double
    var id: String { art + "\(x)\(y)" }
}

/// The shared composition of the loading screen and the main page: the cream placard with the title, Purl waving on her braided rug
/// with the WORD tiles, yarn in the corners, and a slot at the bottom (the loading bar, or the Play button).
/// Sizes come from one unit `u` (the column width), limited by both width and height, so it fits a phone, an iPad upright and an
/// iPad on its side, inside the safe areas, with nothing cropped.
struct IntroStage<Bottom: View>: View {
    @ViewBuilder var bottom: (CGFloat) -> Bottom

    static func unit(_ size: CGSize) -> CGFloat { max(200, min(size.width * 0.9, size.height / 1.95)) }

    var body: some View {
        ZStack {
            KnitBackground()
            GeometryReader { geo in
                let u = Self.unit(geo.size)
                let m = min(geo.size.width, geo.size.height)
                ZStack {
                    ForEach(IntroStage.decor(portrait: geo.size.height >= geo.size.width)) { d in
                        Pic(d.art).frame(width: m * d.size, height: m * d.size)
                            .rotationEffect(.degrees(d.tilt))
                            .position(x: geo.size.width * d.x, y: geo.size.height * d.y)
                    }
                    VStack(spacing: u * 0.03) {
                        Title(u: u)
                        Cluster(u: u)
                        bottom(u)
                            .frame(maxHeight: .infinity)
                    }
                    .frame(width: geo.size.width)
                }
                .accessibilityElement(children: .contain)
            }
        }
    }

    /// Corner decoration, per orientation. Kept off the placard, the cat and the bottom slot.
    static func decor(portrait: Bool) -> [Decor] {
        if portrait {
            return [
                Decor(art: "n-yarn-coral", x: 0.13, y: 0.36, size: 0.27, tilt: -8),
                Decor(art: "n-yarn-purple", x: 0.87, y: 0.41, size: 0.27, tilt: 6),
                Decor(art: "n-hooks", x: 0.78, y: 0.285, size: 0.17, tilt: 12),
                Decor(art: "n-yarn-teal", x: 0.09, y: 0.60, size: 0.22, tilt: 0),
                Decor(art: "n-yarn-mustard", x: 0.80, y: 0.58, size: 0.22, tilt: -6),
                Decor(art: "n-strand-purple", x: 0.07, y: 0.86, size: 0.2, tilt: 0),
                Decor(art: "n-strand-coral", x: 0.70, y: 0.935, size: 0.26, tilt: 0),
                Decor(art: "n-sprig-a", x: 0.10, y: 0.95, size: 0.14, tilt: -10),
                Decor(art: "n-heart", x: 0.93, y: 0.92, size: 0.09, tilt: 8),
                Decor(art: "n-flower", x: 0.92, y: 0.06, size: 0.14, tilt: 0),
                Decor(art: "n-yarn-coral", x: 0.07, y: 0.05, size: 0.14, tilt: 12),
            ]
        }
        return [
            Decor(art: "n-yarn-coral", x: 0.10, y: 0.30, size: 0.26, tilt: -8),
            Decor(art: "n-yarn-purple", x: 0.90, y: 0.30, size: 0.26, tilt: 6),
            Decor(art: "n-hooks", x: 0.87, y: 0.62, size: 0.22, tilt: 18),
            Decor(art: "n-yarn-teal", x: 0.09, y: 0.66, size: 0.22, tilt: 0),
            Decor(art: "n-yarn-mustard", x: 0.20, y: 0.88, size: 0.2, tilt: -6),
            Decor(art: "n-flower", x: 0.92, y: 0.90, size: 0.16, tilt: 0),
            Decor(art: "n-heart", x: 0.06, y: 0.07, size: 0.10, tilt: -8),
            Decor(art: "n-sprig-a", x: 0.94, y: 0.07, size: 0.13, tilt: 10),
        ]
    }

    /// The cloud placard with the game's name. The title lettering is Kelly's art; VoiceOver reads the live name.
    private struct Title: View {
        let u: CGFloat
        var body: some View {
            ZStack {
                Pic("n-cloud", stretch: true) { Capsule().fill(Theme.cream) }
                Pic("n-title", stretch: false) { Text(S.title).font(.system(size: u * 0.12, weight: .heavy, design: .rounded)).foregroundStyle(Theme.ink) }
                    .padding(.horizontal, u * 0.13).padding(.vertical, u * 0.07).padding(.top, u * 0.02)
            }
            .frame(width: u, height: u * 0.5)
            .accessibilityElement(children: .ignore).accessibilityLabel(S.title).accessibilityAddTraits(.isHeader)
        }
    }

    /// Purl waving on the braided rug with the four WORD tiles beside her.
    private struct Cluster: View {
        let u: CGFloat
        var body: some View {
            ZStack(alignment: .topLeading) {
                Pic("n-rug").frame(width: u * 0.96, height: u * 0.96 * 0.7)
                    .position(x: u * 0.5, y: u * 0.60)
                tile("n-tile-w", x: 0.17, y: 0.47, rot: -6)
                tile("n-tile-o", x: 0.29, y: 0.40, rot: 4)
                tile("n-tile-r", x: 0.22, y: 0.63, rot: -4)
                tile("n-tile-d", x: 0.36, y: 0.70, rot: 8)
                Pic("n-purl").frame(width: u * 0.56, height: u * 0.62)
                    .position(x: u * 0.55, y: u * 0.33)
            }
            .frame(width: u, height: u * 0.92)
            .accessibilityHidden(true)
        }
        private func tile(_ art: String, x: CGFloat, y: CGFloat, rot: Double) -> some View {
            Pic(art).frame(width: u * 0.17, height: u * 0.17).rotationEffect(.degrees(rot)).position(x: u * x, y: u * y)
        }
    }
}

/// The big red Play button: Kelly's blank coral patch with her Play lettering on it. The label names it for VoiceOver.
struct PlayPatchButton: View {
    let u: CGFloat
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            ZStack {
                Pic("n-play-patch", stretch: true) { Capsule().fill(Theme.stitch) }
                Pic("n-play-word") { Text(S.play).font(.system(size: u * 0.1, weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream) }
                    .frame(width: u * 0.42, height: u * 0.14)
            }
            .frame(width: u * 0.66, height: u * 0.66 / 3.1)
        }
        .buttonStyle(SquashStyle())
        .accessibilityLabel(S.play)
    }
}
#endif
