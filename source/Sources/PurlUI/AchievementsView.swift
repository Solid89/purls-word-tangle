#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// Achievements: the main set first, the long-term goals in their own section below. Done-but-unclaimed ones
/// say so with a Claim button; claimed ones carry a check mark (shape, not just colour).
struct AchievementsView: View {
    @Environment(AppModel.self) private var app
    @State private var shown: AchievementClaim?

    var body: some View {
        ZStack {
            Theme.teal.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    section(S.achMain, Achievements.all.filter { $0.group == .main })
                    section(S.achLong, Achievements.all.filter { $0.group == .longTerm })
                }
                .padding(16)
            }
        }
        .navigationTitle(S.achievements)
        .overlay { if let c = shown, c.id == "collector", !c.wasOwned { UfoMoment { shown = nil } } }
        .alert(S.achClaimed, isPresented: Binding(get: { shown != nil && !(shown?.id == "collector" && shown?.wasOwned == false) }, set: { if !$0 { shown = nil } })) {
            Button(S.ok) { shown = nil }
        } message: { Text(message()) }
    }

    func section(_ title: String, _ list: [Achievement]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title).font(.system(.title3, design: .rounded, weight: .heavy)).foregroundStyle(Theme.cream)
            ForEach(list) { row($0) }
        }
    }

    func row(_ a: Achievement) -> some View {
        let p = app.profile, got = p.progress(a), reached = p.isReached(a), claimed = p.isClaimed(a)
        return StitchedCard(fill: claimed ? Theme.cream.opacity(0.85) : Theme.cream) {
            HStack(spacing: 12) {
                Image(systemName: claimed ? "checkmark.seal.fill" : (reached ? "gift.fill" : "circle.dotted")).font(.system(size: 26))
                    .foregroundStyle(reached ? Theme.stitch : Theme.ink.opacity(0.5)).frame(width: 34)
                VStack(alignment: .leading, spacing: 3) {
                    Text(a.title).font(.system(.headline, design: .rounded, weight: .heavy))
                    Text(a.detail).font(.system(.footnote, design: .rounded))
                    if !reached { ProgressView(value: Double(min(got, a.goal)), total: Double(a.goal)).tint(Theme.stitch)
                        Text("\(min(got, a.goal)) / \(a.goal)").font(.system(.caption2, design: .rounded)) }
                    Text(S.achReward + " " + describe(a.payout)).font(.system(.caption, design: .rounded, weight: .semibold))
                }
                Spacer(minLength: 4)
                if reached && !claimed {
                    Button(S.achClaim) { app.update { shown = $0.claim(a.id) } }.buttonStyle(.borderedProminent).tint(Theme.stitch)
                }
            }
            .foregroundStyle(Theme.ink)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(a.title). \(a.detail). " + (claimed ? S.achClaimed : (reached ? S.achReady : "\(min(got, a.goal)) / \(a.goal)")))
    }

    func describe(_ p: Achievement.Payout) -> String {
        switch p {
        case .buttons(let n): return "\(n) \(S.buttonsWord)"
        case .hints(let n): return "\(n) " + (n == 1 ? S.hintOne : S.hintsWord)
        case .checks(let n): return "\(n) " + (n == 1 ? S.checkOne : S.checksWord)
        case .collectible(let c): return Content.shared.collectibles[c].name
        }
    }

    func message() -> String {
        guard let c = shown, let a = Achievements.find(c.id) else { return "" }
        return a.title + ": " + describe(c.payout) + (c.wasOwned ? " (" + S.achAlready + ")" : "")
    }
}

/// How many achievements are waiting to be claimed (for the hub's badge).
struct ClaimBadge: View {
    let count: Int
    var body: some View {
        if count > 0 {
            Text("\(count)").font(.system(size: 12, weight: .heavy, design: .rounded)).foregroundStyle(.white)
                .padding(.horizontal, 6).padding(.vertical, 2).background(Capsule().fill(Theme.stitch)).offset(x: 14, y: -14)
        }
    }
}
#endif
