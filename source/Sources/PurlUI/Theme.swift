#if canImport(SwiftUI)
import SwiftUI

/// The look: warm cream cards with dashed stitching over knitted teal. Colours come from the art direction.
enum Theme {
    static let teal = Color(red: 0.24, green: 0.44, blue: 0.43)
    static let deepTeal = Color(red: 0.12, green: 0.30, blue: 0.34)
    static let cream = Color(red: 0.98, green: 0.92, blue: 0.82)
    static let stitch = Color(red: 0.86, green: 0.36, blue: 0.27)
    static let ink = Color(red: 0.28, green: 0.14, blue: 0.08)
    static let wool = Color(red: 0.93, green: 0.42, blue: 0.36)
    static let gold = Color(red: 0.89, green: 0.64, blue: 0.24)
}

/// A felt card with dashed stitching. Solid fills only: never a pale wash or gloss over artwork.
struct StitchedCard<Content: View>: View {
    var fill: Color = Theme.cream
    var radius: CGFloat = 22
    var pad: CGFloat = 14
    @ViewBuilder var content: Content
    var body: some View {
        content
            .padding(pad)
            .background(RoundedRectangle(cornerRadius: radius).fill(fill))
            .overlay(RoundedRectangle(cornerRadius: radius - 6).inset(by: 7)
                .stroke(Theme.stitch, style: StrokeStyle(lineWidth: 2, dash: [6, 5])))
    }
}

/// Immediate tap feedback: the button squashes the moment a finger lands. A tap that shows nothing is unacceptable.
/// Menu buttons also make a very quiet tap sound; buttons that play their own sound (tiles, keys, actions) pass `quiet: false`.
struct SquashStyle: ButtonStyle {
    var quiet = true, dims = true
    func makeBody(configuration: Configuration) -> some View { SquashBody(configuration: configuration, quiet: quiet, dims: dims) }
}

private struct SquashBody: View {
    let configuration: ButtonStyleConfiguration
    let quiet: Bool, dims: Bool
    @Environment(AppModel.self) private var app
    var body: some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .brightness(configuration.isPressed && dims ? -0.06 : 0)      // darker, never whiter
            .animation(.easeOut(duration: 0.08), value: configuration.isPressed)
            .onChange(of: configuration.isPressed) { _, down in if down && quiet { app.sfx(.tap, volume: 0.22) } }
            .sensoryFeedback(.impact(flexibility: .soft), trigger: configuration.isPressed) { _, down in down }   // a small tap under the finger on every button
    }
}
#endif
