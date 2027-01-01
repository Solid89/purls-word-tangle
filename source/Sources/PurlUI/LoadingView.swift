#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The loading screen, shown at every launch: the intro picture, live "Loading..." above a yarn-strand bar drawn in code, and one
/// saying below it (a different one each launch, the first being "Untangling letters..."). It stays for `minimum` seconds so the
/// player sees it, then calls `finished` by itself, so it can never be a dead end. Pass `progress` to freeze a frame (for screenshots).
struct LoadingView: View {
    var minimum: Double = 1.8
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
                    .shadow(color: .black.opacity(0.4), radius: 2, y: 1).position(lay.pt(0.5, 0.755))
                YarnBar(value: progress ?? p).frame(width: sw * 0.84, height: max(20, sw * 0.08)).position(lay.pt(0.5, 0.80))
                Text(saying).font(.system(size: max(14, sw * 0.048), weight: .semibold, design: .rounded)).foregroundStyle(Theme.cream)
                    .shadow(color: .black.opacity(0.4), radius: 2, y: 1).multilineTextAlignment(.center).lineLimit(2)
                    .frame(width: sw * 0.84).position(lay.pt(0.5, 0.85))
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

/// A strand of yarn that fills from the left: a dark groove, then Kelly's twisted red rope laid end to end along it, with a ball of
/// her coral yarn riding the end. The rope tile is a picture; the groove is drawn in code, so it scales to any screen. The fill is
/// also a shape (length), never colour alone.
struct YarnBar: View {
    var value: Double
    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height, w = geo.size.width
            let v = min(1, max(0, value))
            let fill = max(h, w * v)
            let rope = h * 0.86
            ZStack(alignment: .leading) {
                Capsule().fill(Color.black.opacity(0.28)).overlay(Capsule().stroke(Theme.cream.opacity(0.55), style: StrokeStyle(lineWidth: max(2, h * 0.1), dash: [h * 0.5, h * 0.35])).padding(h * 0.08))
                ropeFill(width: fill - h * 0.1, height: rope).padding(.leading, h * 0.11)
                // the end of the strand is a real ball of Kelly's coral yarn, riding the fill
                Pic("n-yarn-coral").frame(width: h * 2.1).shadow(color: .black.opacity(0.5), radius: h * 0.16, y: h * 0.12)
                    .offset(x: min(w - h * 2.1, fill - h * 1.05), y: 0)
            }
        }
        .accessibilityHidden(true)
    }

    @ViewBuilder private func ropeFill(width: CGFloat, height: CGFloat) -> some View {
        #if canImport(ImageIO)
        if let cg = PicCache.image("n-rope-h") {
            Image(decorative: cg, scale: CGFloat(cg.height) / height).resizable(resizingMode: .tile)
                .frame(width: max(height, width), height: height).clipShape(Capsule())
                .shadow(color: .black.opacity(0.4), radius: height * 0.08, y: height * 0.06)
        } else { Capsule().fill(Theme.stitch).frame(width: max(height, width), height: height) }
        #else
        Capsule().fill(Theme.stitch).frame(width: max(height, width), height: height)
        #endif
    }
}
#endif
