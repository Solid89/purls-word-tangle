#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The UFO is the last piece of the collection, so claiming it is a bigger moment than a normal popup:
/// a saucer flies in, lands with a bounce and beams down, buttons burst out. A tap or Reduce Motion goes to the end.
struct UfoMoment: View {
    let done: () -> Void
    @Environment(\.accessibilityReduceMotion) private var still
    @State private var landed = false
    @State private var beam = false
    @State private var burst = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.7).ignoresSafeArea()
            VStack(spacing: 18) {
                Text(S.ufoTitle).font(.system(.largeTitle, design: .rounded, weight: .heavy)).foregroundStyle(Theme.gold).multilineTextAlignment(.center)
                ZStack {
                    Triangle().fill(Theme.gold.opacity(beam ? 0.55 : 0)).frame(width: 120, height: 90).rotationEffect(.degrees(180)).offset(y: 64)
                    saucer
                }
                .frame(height: 170)
                .offset(y: landed ? 0 : -420)
                Text(S.ufoBody).font(.system(.title3, design: .rounded, weight: .bold)).foregroundStyle(Theme.cream).multilineTextAlignment(.center)
                HoppingPurl().scaleEffect(0.7).frame(height: 84)
                Button(S.ok, action: done).buttonStyle(.borderedProminent).controlSize(.large).tint(Theme.stitch)
            }
            .padding(28)
            if burst { Burst() }
        }
        .sensoryFeedback(.success, trigger: burst) { _, now in now }
        .task {
            if still { landed = true; beam = true; burst = false; return }
            withAnimation(.spring(response: 0.9, dampingFraction: 0.55)) { landed = true }
            try? await Task.sleep(nanoseconds: 900_000_000)
            withAnimation(.easeIn(duration: 0.4)) { beam = true }
            try? await Task.sleep(nanoseconds: 400_000_000)
            burst = true
        }
        .accessibilityElement(children: .contain)
    }

    /// A drawn saucer: dome, body, three lamps. Shapes carry it, not colour alone.
    var saucer: some View {
        ZStack {
            Circle().fill(Theme.cream).frame(width: 64, height: 64).offset(y: -26)
            Ellipse().fill(Theme.stitch).frame(width: 150, height: 44)
            Ellipse().stroke(Theme.cream, style: StrokeStyle(lineWidth: 2, dash: [6, 4])).frame(width: 136, height: 32)
            HStack(spacing: 30) { ForEach(0..<3, id: \.self) { _ in Circle().fill(Theme.gold).frame(width: 12, height: 12) } }
        }
        .accessibilityLabel(S.ufoTitle)
    }
}

/// Purl, the orange felt cat, waving. The cat hops.
struct HoppingPurl: View {
    @State private var up = false
    @Environment(\.accessibilityReduceMotion) private var still
    var body: some View {
        Pic("h-cat").frame(width: 132, height: 136)
            .offset(y: !still && up ? -10 : 0)
            .onAppear { guard !still else { return }; withAnimation(.easeInOut(duration: 0.35).repeatForever(autoreverses: true)) { up = true } }
            .accessibilityHidden(true)
    }
}

struct Triangle: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path(); p.move(to: CGPoint(x: r.midX, y: r.minY)); p.addLine(to: CGPoint(x: r.maxX, y: r.maxY)); p.addLine(to: CGPoint(x: r.minX, y: r.maxY)); p.closeSubpath(); return p
    }
}
#endif
