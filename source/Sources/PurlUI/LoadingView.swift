#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The loading screen, shown at every launch: the intro picture, live "Loading..." above a yarn-strand bar drawn in code, and one
/// saying below it (a different one each launch, the first being "Untangling letters..."). It stays for `minimum` seconds so the
/// player sees it, then calls `finished` by itself, so it can never be a dead end. Pass `progress` to freeze a frame (for screenshots).
struct LoadingView: View {
    /// The loading screen always stays at least this long, so the bar can fill from empty to full and the player sees it.
    static let minimumSeconds: Double = 2.5
    /// A short pause once the bar is full, before the screen fades to the main page.
    static let holdSeconds: Double = 0.35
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
                // Kelly's yarn lettering for "Loading..." and for the first saying; the other sayings are live text
                Pic("h-t-loading", stretch: true) { Text(S.loading).font(.system(size: max(17, sw * 0.06), weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream) }
                    .frame(width: sw * 0.5, height: sw * 0.5 * 281 / 827).shadow(color: .black.opacity(0.45), radius: 2, y: 1)
                    .position(lay.pt(0.5, 0.812))
                TrayBar(value: progress ?? p).frame(width: sw * 0.8, height: sw * 0.8 * 106 / 919).position(lay.pt(0.5, 0.878))
                if saying == LoadingSayings.saying(launch: 0) {
                    Pic("h-t-untangle", stretch: true) { Text(saying).font(.system(size: max(14, sw * 0.048), weight: .bold, design: .rounded)).foregroundStyle(Theme.cream) }
                        .frame(width: sw * 0.6, height: sw * 0.6 * 220 / 888).shadow(color: .black.opacity(0.45), radius: 2, y: 1)
                        .position(lay.pt(0.5, 0.945))
                } else {
                    Text(saying).font(.system(size: max(14, sw * 0.048), weight: .bold, design: .rounded)).foregroundStyle(Theme.cream)
                        .shadow(color: .black.opacity(0.5), radius: 2, y: 1).multilineTextAlignment(.center).lineLimit(2)
                        .frame(width: sw * 0.84).position(lay.pt(0.5, 0.945))
                }
            }
        }
        .accessibilityElement(children: .combine).accessibilityLabel("\(S.loading) \(saying)")
        .task {
            guard progress == nil else { return }
            if reduceMotion { p = 1 } else { withAnimation(.easeInOut(duration: minimum)) { p = 1 } }
            try? await Task.sleep(nanoseconds: UInt64((minimum + LoadingView.holdSeconds) * 1_000_000_000))   // bar full, a short pause, then on
            finished()
        }
    }
}

/// The loading bar, from Kelly's art: her stitched felt ring (hollow inside) drawn on top, her orange rope filling the trough from the
/// left (clipped to a rounded end, so it is always a clean strand, and hidden by the ring's edge), and her orange yarn ball sitting still
/// at the far right. Numbers are in the ring art's own pixels (919 x 106); the trough is 868 x 57 at (25, 24).
struct TrayBar: View {
    var value: Double
    var body: some View {
        GeometryReader { geo in
            let u = geo.size.width / 919
            let v = min(1, max(0, value))
            let fillW = (57 + 744 * v) * u
            ZStack(alignment: .topLeading) {
                Capsule().fill(LinearGradient(colors: [Color(red: 0.71, green: 0.54, blue: 0.35), Color(red: 0.84, green: 0.69, blue: 0.49), Color(red: 0.82, green: 0.67, blue: 0.47)], startPoint: .top, endPoint: .bottom))
                    .frame(width: 868 * u, height: 57 * u).offset(x: 25 * u, y: 24 * u)
                ropeFill(u: u).frame(width: 844 * u, height: 57 * u, alignment: .leading).clipped()
                    .mask(alignment: .leading) { Capsule().frame(width: fillW, height: 57 * u) }
                    .offset(x: 25 * u, y: 24 * u)
                Pic("h-ring", stretch: true).frame(width: 919 * u, height: 106 * u)
                    .shadow(color: .black.opacity(0.5), radius: u * 6, y: u * 4)
                Pic("h-yarn", stretch: true).frame(width: 220 * u, height: 151 * u)
                    .shadow(color: .black.opacity(0.5), radius: u * 6, y: u * 4)
                    .offset(x: 772 * u, y: 0.5 * u)     // the ball stays put at the far right; only the bar moves
            }
        }
        .accessibilityHidden(true)
    }

    @ViewBuilder private func ropeFill(u: CGFloat) -> some View {
        #if canImport(ImageIO)
        if let cg = PicCache.image("h-fill") {
            Image(decorative: cg, scale: 1).resizable().frame(width: 844 * u, height: 57 * u)
        } else { Color(red: 0.85, green: 0.38, blue: 0.13) }
        #else
        Color(red: 0.85, green: 0.38, blue: 0.13)
        #endif
    }
}
#endif
