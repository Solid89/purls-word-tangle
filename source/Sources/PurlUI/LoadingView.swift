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

/// A strand of yarn that fills from the left: a dark groove, then a twisted coral rope with a ball of yarn riding the end.
/// Drawn in code (no picture), so it scales to any screen. The fill is also a shape (length), never colour alone.
struct YarnBar: View {
    var value: Double
    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height, w = geo.size.width
            let v = min(1, max(0, value))
            let fill = max(h, w * v)
            ZStack(alignment: .leading) {
                Capsule().fill(Color.black.opacity(0.28)).overlay(Capsule().stroke(Theme.cream.opacity(0.55), style: StrokeStyle(lineWidth: max(2, h * 0.1), dash: [h * 0.5, h * 0.35])).padding(h * 0.08))
                Capsule().fill(Theme.stitch).frame(width: fill - h * 0.1, height: h * 0.78).padding(.leading, h * 0.11)
                    .overlay(alignment: .leading) {
                        // the twist: slanted light strokes along the rope
                        Canvas { ctx, size in
                            var x: CGFloat = h * 0.3
                            while x < size.width - h * 0.3 {
                                var path = Path(); path.move(to: CGPoint(x: x, y: size.height * 0.82)); path.addLine(to: CGPoint(x: x + h * 0.22, y: size.height * 0.18))
                                ctx.stroke(path, with: .color(Color(red: 0.99, green: 0.62, blue: 0.52)), style: StrokeStyle(lineWidth: max(2, h * 0.1), lineCap: .round))
                                x += h * 0.3
                            }
                        }
                        .frame(width: fill - h * 0.1, height: h * 0.78).padding(.leading, h * 0.11).clipShape(Capsule())
                    }
                // the end of the strand is a real ball of Kelly's coral yarn, riding the fill
                Pic("n-yarn-coral").frame(width: h * 2.1).shadow(color: .black.opacity(0.5), radius: h * 0.16, y: h * 0.12)
                    .offset(x: min(w - h * 2.1, fill - h * 1.05), y: 0)
            }
        }
        .accessibilityHidden(true)
    }
}
#endif
