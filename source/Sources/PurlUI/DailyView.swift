#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The daily puzzle: one a day, with a streak. Done days say so plainly (a check mark, not just a colour).
struct DailyView: View {
    @Environment(AppModel.self) private var app
    @State private var prize: Profile.LadderPrize?

    /// The 7-day daily bonus: one step a day, claimed with a button. Day 7 is a surprise.
    var ladder: some View {
        let p = app.profile
        return StitchedCard {
            VStack(spacing: 10) {
                Text(S.ladderTitle).font(.system(.headline, design: .rounded, weight: .heavy))
                HStack(spacing: 6) {
                    ForEach(1...7, id: \.self) { d in
                        let past = d < p.ladderDay || (d == p.ladderDay && p.ladderClaimed)
                        VStack(spacing: 2) {
                            ladderStep(d, past: past, current: d == p.ladderDay)
                            Text("\(d)").font(.system(.caption2, design: .rounded, weight: .bold))
                        }
                        .frame(maxWidth: .infinity).opacity(d == p.ladderDay ? 1 : 0.7)
                        .overlay { if d == p.ladderDay { RoundedRectangle(cornerRadius: 8).stroke(Theme.stitch, lineWidth: 2) } }
                        .accessibilityElement(children: .combine).accessibilityLabel(S.ladderDay(d) + (past ? ", " + S.achClaimed : ""))
                    }
                }
                if p.ladderClaimed { Text(S.ladderClaimed).font(.system(.subheadline, design: .rounded)) }
                else { Button(S.ladderClaim) { app.update { prize = $0.claimLadder(date: DayClock.dateString()) } }.buttonStyle(.borderedProminent) }
            }
            .frame(maxWidth: .infinity).foregroundStyle(Theme.ink)
        }
    }

    /// Today's puzzle on the quilted card (its calendar badge is part of the art, top-right). The card keeps its own
    /// proportions so the badge is never stretched; the words are live text.
    func card(done: Bool, secret: MessageDailyPlan?, title: String, hint: String, plan: DailyPlan) -> some View {
        Pic("daily-card") { StitchedCard { Color.clear.frame(height: 220) } }
            .frame(maxWidth: .infinity)
            .overlay {
                VStack(spacing: 4) {
                    if done {
                        if PicCache.has("purl-sleep") { Pic("purl-sleep").frame(width: 100, height: 64).accessibilityHidden(true) }   // asleep: back tomorrow
                        Text(S.dailyDone).font(.system(.subheadline, design: .rounded, weight: .semibold)).multilineTextAlignment(.center).lineLimit(2).minimumScaleFactor(0.7)
                    } else {
                        Text(title).font(.system(.title3, design: .rounded, weight: .heavy)).multilineTextAlignment(.center).lineLimit(1).minimumScaleFactor(0.6)
                        Text(hint).font(.system(.footnote, design: .rounded)).multilineTextAlignment(.center).lineLimit(1).minimumScaleFactor(0.6)
                    }
                    HStack(spacing: 8) {
                        streakBadges(done: done)
                        Text(S.streak(app.profile.streak)).font(.system(.subheadline, design: .rounded, weight: .bold))
                    }
                    if !done { Button(S.dailyPlay) { app.go(secret == nil ? .dailyPlay : .dailySecret) }.buttonStyle(.borderedProminent).controlSize(.regular) }
                }
                .foregroundStyle(Theme.ink)
                .padding(.horizontal, 30).padding(.top, 58).padding(.bottom, 20)
            }
    }

    /// One step of the ladder: a check coin when claimed, the red coin for today, a padlock coin ahead, the gift on day 7.
    /// Each differs in shape or icon, not just colour.
    @ViewBuilder func ladderStep(_ d: Int, past: Bool, current: Bool) -> some View {
        if d == 7 && !past { Pic("daily-gift") { Image(systemName: "gift.fill").font(.title3) }.frame(width: 34, height: 34) }
        else if past { Pic("coin-done") { Image(systemName: "checkmark.circle.fill").font(.title3) }.frame(width: 34, height: 34) }
        else if current { Pic("coin-today") { Image(systemName: "circle.fill").font(.title3) }.frame(width: 38, height: 38) }
        else { Pic("coin-locked") { Image(systemName: "lock.circle.fill").font(.title3) }.frame(width: 34, height: 34) }
    }

    /// Flame + rosette: the streak. The number is live text on the rosette.
    func streakBadges(done: Bool) -> some View {
        HStack(spacing: 6) {
            Pic("daily-flame") { Image(systemName: "flame.fill").font(.title).foregroundStyle(Theme.stitch) }.frame(width: 34, height: 42)
            ZStack {
                Pic("daily-rosette") { Image(systemName: "rosette").font(.title) }.frame(width: 44, height: 50)
                Text("\(app.profile.streak)").font(.system(.subheadline, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink).offset(y: -3)
            }
        }
        .accessibilityElement(children: .ignore).accessibilityLabel(S.streak(app.profile.streak))
    }

    func prizeText() -> String {
        switch prize {
        case .buttons(let n)?, .fullHome(let n)?: return "+\(n) \(S.buttonsWord)"
        case .hints(let n)?: return "+\(n) " + (n == 1 ? S.hintOne : S.hintsWord)
        case .checks(let n)?: return "+\(n) " + (n == 1 ? S.checkOne : S.checksWord)
        case .collectible(let c)?: return S.foundIt + " " + Content.shared.collectibles[c].name
        case nil: return ""
        }
    }

    var body: some View {
        let day = DayClock.dayNumber()
        let plan = DailyPlan(day: day, profile: app.profile)
        let done = plan.isDone(app.profile)
        let level = plan.level()
        let secret = MessageDailyPlan(day: day, profile: app.profile)
        let title = secret.map { Content.shared.messages[$0.source].title } ?? level.title
        let hint = secret == nil ? level.hint : S.dailySecretHint
        ZStack {
            Theme.teal.ignoresSafeArea()
            VStack(spacing: 18) {
                card(done: done, secret: secret, title: title, hint: hint, plan: plan)
                ladder
                Spacer()
            }
            .padding(20)
            .alert(S.ladderPopup, isPresented: Binding(get: { prize != nil }, set: { if !$0 { prize = nil } })) { Button(S.ok) { prize = nil } } message: { Text(prizeText()) }
        }
        .purlScreen(S.dailyTitle, art: "daily-title")
    }
}
#endif
