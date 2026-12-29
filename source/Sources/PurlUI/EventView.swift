#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The running seasonal event: five levels in order, a collectible for finishing all five.
struct EventView: View {
    @Environment(AppModel.self) private var app

    var body: some View {
        ZStack {
            Theme.teal.ignoresSafeArea()
            ScrollView {
                if let plan = Events.current() { content(plan) }
                else { StitchedCard { Text(S.eventNone).font(.system(.headline, design: .rounded)).foregroundStyle(Theme.ink) }.padding(16) }
            }
        }
        .navigationTitle(S.eventTitle)
    }

    func content(_ plan: EventPlan) -> some View {
        let done = plan.done(app.profile)
        return VStack(spacing: 12) {
            StitchedCard {
                VStack(spacing: 6) {
                    Image(systemName: done >= 5 ? "checkmark.seal.fill" : "sparkles").font(.system(size: 40)).foregroundStyle(Theme.stitch)
                    Text(plan.event.name).font(.system(.title, design: .rounded, weight: .heavy))
                    Text(S.eventLevels(done)).font(.system(.headline, design: .rounded))
                    Text(Content.shared.collectibles[plan.event.prize].name).font(.system(.subheadline, design: .rounded))
                }
                .frame(maxWidth: .infinity).foregroundStyle(Theme.ink)
            }
            ForEach(0..<5, id: \.self) { i in
                let can = plan.canPlay(i, profile: app.profile), finished = i < done
                Button { if can { app.go(.eventPlay(i)) } } label: {
                    StitchedCard(fill: can ? Theme.cream : Theme.deepTeal) {
                        HStack {
                            Image(systemName: finished ? "checkmark.seal.fill" : (can ? "play.circle.fill" : "lock.fill")).font(.title2)
                            Text(plan.level(i).title).font(.system(.headline, design: .rounded, weight: .heavy))
                            Spacer()
                            Text("\(i + 1)").font(.system(.headline, design: .rounded))
                        }
                        .foregroundStyle(can ? Theme.ink : Theme.cream)
                    }
                }
                .buttonStyle(SquashStyle()).disabled(!can)
                .accessibilityLabel("\(S.level(i + 1)), \(plan.level(i).title), " + (finished ? S.achClaimed : (can ? S.ok : S.locked)))
            }
        }
        .padding(16)
    }
}
#endif
