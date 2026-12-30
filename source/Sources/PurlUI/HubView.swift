#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The mode-select hub: two doors, same house. Worlds and Secret Messages are both visible from day one;
/// secret messages are never buried behind Home. Map / Home / Daily sit along the bottom.
struct HubView: View {
    @Environment(AppModel.self) private var app

    var body: some View {
        ZStack {
            Theme.teal.ignoresSafeArea()
            VStack(spacing: 14) {
                HStack {
                    if let plan = Events.current() {
                        Button { app.go(.event) } label: {
                            Label(plan.event.name, systemImage: "sparkles").font(.system(.subheadline, design: .rounded, weight: .heavy))
                                .padding(.horizontal, 12).padding(.vertical, 8).background(Capsule().fill(Theme.gold)).foregroundStyle(Theme.ink)
                        }
                        .buttonStyle(SquashStyle()).accessibilityLabel(S.eventTitle + ": " + plan.event.name)
                    }
                    Spacer()
                    Button { app.go(.settings) } label: { Image(systemName: "gearshape.fill").font(.title2).frame(width: 44, height: 44).foregroundStyle(Theme.cream) }
                        .buttonStyle(SquashStyle()).accessibilityLabel(S.settings)
                }
                titlePlaque
                HStack(alignment: .top, spacing: 12) {
                    DoorCard(title: S.worlds, blurb: S.worldsBlurb, art: Art.doorWorlds,
                             fill: Theme.cream, ink: Theme.ink, symbol: "globe.europe.africa.fill") { app.go(.worlds) }
                    DoorCard(title: S.messages, blurb: S.messagesBlurb, art: Art.doorMessages,
                             fill: Theme.deepTeal, ink: Theme.cream, symbol: "envelope.fill") { app.go(.messages) }
                }
                ArtImage(name: Art.purl) { PurlStandIn() }.frame(height: 120)
                bottomBar
            }
            .padding(.horizontal, 16).padding(.vertical, 10)
            .frame(maxWidth: 760)      // iPad: keep the doors a sensible size, centred
        }
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }

    var titlePlaque: some View {
        StitchedCard(radius: 30) {
            Text(S.title).font(.system(.largeTitle, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink)
                .minimumScaleFactor(0.6).lineLimit(1)
        }
        .accessibilityAddTraits(.isHeader)
    }

    var bottomBar: some View {
        HStack(spacing: 12) {
            BarButton(title: S.map, symbol: "map.fill", art: "map-compass") { app.go(.map) }
            BarButton(title: S.home, symbol: "house.fill", art: "icon-home") { app.go(.home) }
            BarButton(title: S.daily, symbol: "calendar", art: "icon-daily") { app.go(.daily) }
            BarButton(title: S.store, symbol: "bag.fill") { app.go(.store) }
            BarButton(title: S.achievements, symbol: "rosette") { app.go(.achievements) }
                .overlay(alignment: .topTrailing) { ClaimBadge(count: app.profile.claimable.count) }
        }
    }
}

/// One of the two big doors. The label and blurb are live text over the art, never baked into it.
struct DoorCard: View {
    let title: String, blurb: String, art: String
    let fill: Color, ink: Color, symbol: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            ZStack(alignment: .bottom) {
                ArtImage(name: art) {
                    StitchedCard(fill: fill, radius: 80) { Color.clear.frame(maxWidth: .infinity, minHeight: 300) }
                }
                VStack(spacing: 6) {
                    Image(systemName: symbol).font(.system(size: 30, weight: .bold)).accessibilityHidden(true)
                    Text(title).font(.system(.title2, design: .rounded, weight: .heavy)).multilineTextAlignment(.center)
                    Text(blurb).font(.system(.footnote, design: .rounded, weight: .semibold)).multilineTextAlignment(.center)
                }
                .foregroundStyle(ink)
                .padding(.bottom, 26).padding(.horizontal, 8)
            }
        }
        .buttonStyle(SquashStyle())
        .accessibilityLabel(title)
        .accessibilityHint(blurb)
    }
}

struct BarButton: View {
    let title: String, symbol: String
    var art: String? = nil
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            StitchedCard(radius: 20, pad: 8) {
                VStack(spacing: 4) {
                    Pic(art ?? "") { Image(systemName: symbol).font(.system(size: 26, weight: .bold)).foregroundStyle(Theme.stitch) }.frame(height: 30)
                    Text(title).font(.system(.subheadline, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink)
                        .lineLimit(1).minimumScaleFactor(0.6).fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .buttonStyle(SquashStyle())
        .accessibilityLabel(title)
    }
}
#endif
