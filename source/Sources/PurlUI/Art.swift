#if canImport(SwiftUI)
import SwiftUI

/// Names of the artwork the app expects in its asset catalog. A screen shows the art when the catalog has it
/// and a drawn stand-in when it does not, so the app always runs and nothing is ever blank.
enum Art {
    static let doorWorlds = "hub-door-worlds"
    static let doorMessages = "hub-door-messages"
    static let purl = "purl-sit"
    static let logo = "title-plaque"
}

struct ArtImage<Fallback: View>: View {
    let name: String
    @ViewBuilder var fallback: Fallback
    var body: some View {
        #if canImport(UIKit)
        if UIImage(named: name) != nil { Image(name).resizable().scaledToFit() } else { fallback }
        #else
        fallback
        #endif
    }
}

/// A stand-in Purl: a round yarn ball with ears and a face. Replaced by the art when it is in the catalog.
struct PurlStandIn: View {
    var cheer = false
    @State private var up = false
    @Environment(\.accessibilityReduceMotion) private var still
    var body: some View {
        if cheer && PicCache.has("purl-cheer") {
            Pic("purl-cheer").frame(width: 150, height: 136)
                .offset(y: !still && up ? -10 : 0)
                .onAppear { guard !still else { return }; withAnimation(.easeInOut(duration: 0.35).repeatForever(autoreverses: true)) { up = true } }
                .accessibilityHidden(true)
        } else { drawn }
    }
    var drawn: some View {
        ZStack {
            HStack(spacing: 46) { ear; ear }.offset(y: -34)
            Circle().fill(Theme.wool)
            Circle().stroke(Theme.stitch.opacity(0.7), style: StrokeStyle(lineWidth: 2, dash: [4, 4])).padding(8)
            HStack(spacing: 26) { eye; eye }.offset(y: -4)
            Capsule().fill(Theme.ink).frame(width: 18, height: 4).offset(y: 20)
        }
        .frame(width: 112, height: 112)
        .scaleEffect(x: 1, y: !still && !cheer && up ? 1.035 : 1, anchor: .bottom)     // idle: slow breathing
        .offset(y: !still && cheer && up ? -12 : 0)                                    // cheer: little hops
        .onAppear {
            guard !still else { return }
            withAnimation(cheer ? .easeInOut(duration: 0.35).repeatForever(autoreverses: true) : .easeInOut(duration: 1.8).repeatForever(autoreverses: true)) { up = true }
        }
        .accessibilityHidden(true)
    }
    var ear: some View { Triangle().fill(Theme.wool).frame(width: 28, height: 28) }
    var eye: some View { Circle().fill(Theme.ink).frame(width: 12, height: 12) }
}

struct Triangle: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path(); p.move(to: CGPoint(x: r.midX, y: r.minY)); p.addLine(to: CGPoint(x: r.maxX, y: r.maxY)); p.addLine(to: CGPoint(x: r.minX, y: r.maxY)); p.closeSubpath(); return p
    }
}
#endif
