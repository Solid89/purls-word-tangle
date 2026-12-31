#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The title page, shown first at every launch. There is no loading wait: the Play button is there at once, and one
/// tap goes to the hub. The game's name is live text on the cloud placard (nothing is baked into the art).
struct TitleView: View {
    let play: () -> Void
    var body: some View {
        ZStack {
            Theme.deepTeal.ignoresSafeArea()
            GeometryReader { geo in
                let w = min(geo.size.width, 560)
                VStack(spacing: 14) {
                    Spacer(minLength: 8)
                    ZStack {
                        Pic("title-cloud", stretch: true) { Capsule().fill(Theme.cream) }
                        Text(S.gameTitle).font(.system(size: 34, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink)
                            .multilineTextAlignment(.center).lineLimit(2).minimumScaleFactor(0.6)
                            .padding(.leading, w * 0.26).padding(.trailing, w * 0.12).padding(.vertical, 12)
                    }
                    .frame(width: w, height: w * 0.36)
                    .accessibilityElement(children: .ignore).accessibilityLabel(S.gameTitle).accessibilityAddTraits(.isHeader)
                    Pic("title-purl") { PurlStandIn(cheer: true) }
                        .frame(width: w * 0.6, height: w * 0.45).accessibilityHidden(true)
                    Button(action: play) {
                        Pic("title-play", stretch: true) { Capsule().fill(Theme.stitch) }
                            .frame(width: w * 0.62, height: w * 0.2)
                    }
                    .buttonStyle(SquashStyle()).accessibilityLabel(S.play)
                    Spacer(minLength: 8)
                }
                .frame(maxWidth: .infinity)
                .overlay(alignment: .bottomLeading) { Pic("yarn-purple").frame(width: 92, height: 66).padding(14).accessibilityHidden(true) }
                .overlay(alignment: .bottomTrailing) { Pic("yarn-teal").frame(width: 92, height: 66).padding(14).accessibilityHidden(true) }
                .overlay(alignment: .topTrailing) { Pic("title-sparkle").frame(width: 44, height: 52).padding(.top, 70).padding(.trailing, 24).accessibilityHidden(true) }
            }
        }
    }
}
#endif
