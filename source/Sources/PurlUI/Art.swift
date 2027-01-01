#if canImport(SwiftUI)
import SwiftUI

/// Names of the artwork the app expects in its asset catalog. A screen shows the art when the catalog has it
/// and a drawn stand-in when it does not, so the app always runs and nothing is ever blank.
enum Art {
    static let doorWorlds = "hub-door-worlds"
    static let doorMessages = "hub-door-messages"
    static let purl = "h-cat"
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

/// Purl, the orange felt cat, waving. `cheer` makes the cat hop.
struct PurlStandIn: View {
    var cheer = false
    @State private var up = false
    @Environment(\.accessibilityReduceMotion) private var still
    var body: some View {
        Pic("h-cat").frame(width: 132, height: 136)
            .offset(y: !still && cheer && up ? -10 : 0)
            .onAppear { guard cheer, !still else { return }; withAnimation(.easeInOut(duration: 0.35).repeatForever(autoreverses: true)) { up = true } }
            .accessibilityHidden(true)
    }
}

struct Triangle: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path(); p.move(to: CGPoint(x: r.midX, y: r.minY)); p.addLine(to: CGPoint(x: r.maxX, y: r.maxY)); p.addLine(to: CGPoint(x: r.minX, y: r.maxY)); p.closeSubpath(); return p
    }
}
#endif
