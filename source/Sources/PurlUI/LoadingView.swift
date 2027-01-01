#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The loading screen, shown at every launch: the intro picture, live "Loading..." above a yarn-strand bar drawn in code, and one
/// saying below it (a different one each launch, the first being "Untangling letters..."). It stays for `minimum` seconds so the
/// player sees it, then calls `finished` by itself, so it can never be a dead end. Pass `progress` to freeze a frame (for screenshots).
struct LoadingView: View {
    /// The loading screen always stays at least this long, so the bar can fill from empty to full and the player sees it.
    static let minimumSeconds: Double = 2.5
    var minimum: Double = LoadingView.minimumSeconds
    var saying: String = LoadingSayings.saying(launch: 0)
    var progress: Double? = nil
    let finished: () -> Void
    @State private var p: Double = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        IntroStage { lay in
            let sw = lay.sw
            ZStack {
                Text(S.loading).font(.system(size: max(17, sw * 0.06), weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream)
                    .shadow(color: .black.opacity(0.5), radius: 2, y: 1).position(lay.pt(0.5, 0.835))
                TrayBar(value: progress ?? p).frame(width: sw * 0.8, height: sw * 0.8 * 84 / 655).position(lay.pt(0.5, 0.878))
                Text(saying).font(.system(size: max(14, sw * 0.048), weight: .bold, design: .rounded)).foregroundStyle(Theme.cream)
                    .shadow(color: .black.opacity(0.5), radius: 2, y: 1).multilineTextAlignment(.center).lineLimit(2)
                    .frame(width: sw * 0.84).position(lay.pt(0.5, 0.93))
            }
        }
        .accessibilityElement(children: .combine).accessibilityLabel("\(S.loading) \(saying)")
        .task {
            guard progress == nil else { return }
            if reduceMotion { p = 1 } else { withAnimation(.easeInOut(duration: minimum)) { p = 1 } }
            try? await Task.sleep(nanoseconds: UInt64(minimum * 1_000_000_000))
            finished()
        }
    }
}

/// The loading bar, from Kelly's art: her empty felt tray, her orange rope filling it from the left (clipped to a rounded end, so it is
/// always a clean strand), and her orange yarn ball sitting still at the far right (the rope slides in under it). Numbers are in the art's own pixels (tray 655 x 84).
struct TrayBar: View {
    var value: Double
    var body: some View {
        GeometryReader { geo in
            let u = geo.size.width / 655
            let v = min(1, max(0, value))
            let fillW = (46 + 500 * v) * u
            ZStack(alignment: .topLeading) {
                Pic("h-tray", stretch: true).frame(width: 655 * u, height: 84 * u)
                ropeFill(u: u).frame(width: 553 * u, height: 41 * u, alignment: .leading).clipped()
                    .mask(alignment: .leading) { Capsule().frame(width: fillW, height: 41 * u) }
                    .offset(x: 13 * u, y: 18 * u)
                    .shadow(color: .black.opacity(0.35), radius: u * 2, y: u)
                Pic("h-yarn", stretch: true).frame(width: 181 * u, height: 124 * u)
                    .shadow(color: .black.opacity(0.5), radius: u * 6, y: u * 4)
                    .offset(x: 524 * u, y: -11 * u)     // the ball stays put at the far right, as in the mockup; only the bar moves
            }
        }
        .accessibilityHidden(true)
    }

    @ViewBuilder private func ropeFill(u: CGFloat) -> some View {
        #if canImport(ImageIO)
        if let cg = PicCache.image("h-fill") {
            Image(decorative: cg, scale: 1).resizable().frame(width: 607 * u, height: 41 * u)
        } else { Color(red: 0.85, green: 0.38, blue: 0.13) }
        #else
        Color(red: 0.85, green: 0.38, blue: 0.13)
        #endif
    }
}
#endif
