#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The daily puzzle: one a day, with a streak. Done days say so plainly (a check mark, not just a colour).
struct DailyView: View {
    @Environment(AppModel.self) private var app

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
                StitchedCard {
                    VStack(spacing: 10) {
                        Image(systemName: done ? "checkmark.seal.fill" : (secret == nil ? "calendar" : "envelope.open.fill")).font(.system(size: 44)).foregroundStyle(Theme.stitch)
                        Text(title).font(.system(.title2, design: .rounded, weight: .heavy))
                        Text(hint).font(.system(.subheadline, design: .rounded))
                        if secret == nil && plan.away { Text(S.dailyAway).font(.system(.footnote, design: .rounded)).multilineTextAlignment(.center) }
                        Text(S.streak(app.profile.streak)).font(.system(.headline, design: .rounded, weight: .bold))
                        if done { Text(S.dailyDone).font(.system(.headline, design: .rounded)).multilineTextAlignment(.center) }
                        else { Button(S.dailyPlay) { app.go(secret == nil ? .dailyPlay : .dailySecret) }.buttonStyle(.borderedProminent).controlSize(.large) }
                    }
                    .frame(maxWidth: .infinity).foregroundStyle(Theme.ink)
                }
                Spacer()
            }
            .padding(20)
        }
        .navigationTitle(S.dailyTitle)
    }
}
#endif
