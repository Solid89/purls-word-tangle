#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The calendar: two felt cards that come up from the bottom edge over the level page (Kelly's mockup, 781 x 1358). Above, the days
/// in a row, the spare yarn, the next gift and the week; below, the seven-day bonus. Pull them down anywhere, or tap the background,
/// to put them away. Every word, letter and number is live text.
struct CalendarCards: View {
    @Environment(AppModel.self) private var app
    @Environment(\.accessibilityReduceMotion) private var still
    var settled = false                 // pictures for the tests start with the cards already up
    let close: () -> Void
    @State private var up = false
    @State private var pull: CGFloat = 0
    @State private var aboutYarn = false
    @State private var shakes = 0
    @State private var found: String?

    private var today: Int { DayClock.dayNumber() }
    /// The days in a row as they stand now: still alive when yesterday was played, or the day before with a spare yarn.
    private var run: Int {
        let p = app.profile
        return p.lastDaily >= today - 1 || (p.lastDaily == today - 2 && p.spare > 0) ? p.streak : 0
    }

    var body: some View {
        GeometryReader { geo in
            let safe = geo.safeAreaInsets.bottom
            let full = CGSize(width: geo.size.width, height: geo.size.height + safe)
            let c: CGFloat = min(full.width / 781, (full.height - safe) / 1410)
            let shown = up || settled
            ZStack(alignment: .bottom) {
                Color(red: 0.03, green: 0.13, blue: 0.15).opacity(shown ? 0.38 : 0)
                    .contentShape(Rectangle()).onTapGesture { away() }.accessibilityLabel(S.goalDone).accessibilityAddTraits(.isButton)
                cards(c).frame(width: 781 * c, height: 1358 * c, alignment: .topLeading)
                    .contentShape(Rectangle().inset(by: 0).path(in: CGRect(x: 0, y: 127 * c, width: 781 * c, height: 1231 * c)))
                    .offset(y: shown ? -safe + (pull > 0 ? pull : pull / 6) : full.height)
                    .highPriorityGesture(DragGesture(minimumDistance: 8, coordinateSpace: .global)
                        .onChanged { pull = $0.translation.height }
                        .onEnded { d in
                            let far = d.translation.height > full.height * 0.14 || (d.translation.height > 24 && d.predictedEndTranslation.height > full.height * 0.3)
                            if far { away() } else { withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { pull = 0 } }
                        })
            }
            .frame(width: full.width, height: full.height)
        }
        .ignoresSafeArea(edges: .bottom)
        .onAppear { withAnimation(still ? nil : .spring(response: 0.5, dampingFraction: 0.78)) { up = true } }
        .accessibilityElement(children: .contain).accessibilityAddTraits(.isModal)
    }

    private func away() {
        if still { close(); return }
        withAnimation(.easeIn(duration: 0.26)) { up = false }
        Task { try? await Task.sleep(nanoseconds: 270_000_000); close() }
    }

    private func claim() {
        if app.profile.ladderClaimed { withAnimation(.linear(duration: 0.36)) { shakes += 1 }; return }
        var prize: Profile.LadderPrize?
        app.update { prize = $0.claimLadder(date: DayClock.dateString()) }
        app.sfx(.coin)
        if case .collectible(let i)? = prize { found = Content.shared.collectibles[i].name + ". " + S.placeIt }
        if case .fullHome(let n)? = prize { found = "+\(n) " + S.buttonsWord }
    }

    private func words(_ s: String, _ size: CGFloat, _ weight: Font.Weight = .bold) -> some View {
        Text(s).font(.system(size: size, weight: weight, design: .rounded)).minimumScaleFactor(0.6)
    }

    private func cards(_ c: CGFloat) -> some View {
        ZStack(alignment: .topLeading) {
            ForEach([127, 745] as [CGFloat], id: \.self) { y in
                Pic("p-cal-card1", stretch: true).frame(width: 762 * c, height: 591 * c).feltShadow(1.4).position(x: 396 * c, y: (y + 295.5) * c)
            }
            Pic("h-cat").frame(width: 178 * c, height: 184 * c).feltShadow(0.8).position(x: 395 * c, y: 92 * c).accessibilityHidden(true)
            streakRow(c)
            ForEach(0..<7, id: \.self) { i in day(i, c) }
            bar("p-tu-btn", S.carryOn, 46 * c, Theme.cream) { away() }
                .frame(width: 698 * c, height: 122 * c).feltShadow(1).position(x: 398 * c, y: 619 * c)
            words(S.ladderTitle, 46 * c, .heavy).accessibilityAddTraits(.isHeader).frame(width: 700 * c).position(x: 396 * c, y: 797 * c)
            words(found ?? S.ladderOf(app.profile.ladderDay), 30 * c, .semibold).lineLimit(1).frame(width: 660 * c).position(x: 396 * c, y: 842 * c)
            ForEach(0..<7, id: \.self) { i in bonus(i, c) }
            claimBar(c)
        }
        .foregroundStyle(Ink.brown)
    }

    private func bar(_ art: String, _ label: String, _ size: CGFloat, _ ink: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Pic(art, stretch: true) { Capsule().fill(Theme.stitch) }
                .overlay { words(label, size, .heavy).foregroundStyle(ink).shadow(color: .black.opacity(ink == Theme.cream ? 0.45 : 0), radius: 1, y: 1) }
        }
        .buttonStyle(SquashStyle())
    }

    /// Once claimed the button is dark; a tap shakes it and buzzes, and nothing else happens.
    private func claimBar(_ c: CGFloat) -> some View {
        let used = app.profile.ladderClaimed
        return bar("p-cal-claim", S.ladderClaim, 44 * c, Ink.brown) { claim() }
            .saturation(used ? 0.7 : 1).colorMultiply(Color(white: used ? 0.62 : 1))
            .frame(width: 706 * c, height: 100 * c).feltShadow(1)
            .modifier(Shake(t: CGFloat(shakes)))
            .sensoryFeedback(.error, trigger: shakes)
            .accessibilityValue(used ? S.achClaimed : "")
            .position(x: 397 * c, y: 1253 * c)
    }

    @ViewBuilder private func streakRow(_ c: CGFloat) -> some View {
        let p = app.profile, n = run
        let note = aboutYarn ? (p.spare > 0 ? S.yarnSaves : S.yarnBack(n / 7 * 7 + 7)) : (n == 1 ? S.dayInRow : S.daysInRow)
        HStack(spacing: 14 * c) {
            words("\(n)", 84 * c, .heavy).foregroundStyle(Color(red: 0.86, green: 0.23, blue: 0.13))
                .shadow(color: Color(red: 0.61, green: 0.14, blue: 0.07), radius: 0, y: 3 * c).lineLimit(1).fixedSize()
            words(note, 33 * c).lineLimit(2).fixedSize(horizontal: false, vertical: true)
        }
        .frame(width: 324 * c, height: 110 * c).position(x: 218 * c, y: 273 * c).accessibilityElement(children: .combine)
        Button { aboutYarn.toggle() } label: {
            Pic("p-cal-ball").saturation(p.spare > 0 ? 1 : 0.1).colorMultiply(Color(white: p.spare > 0 ? 1 : 0.8)).frame(width: 104 * c, height: 104 * c)
        }
        .buttonStyle(SquashStyle()).feltShadow(0.8).accessibilityLabel(p.spare > 0 ? S.yarnSaves : S.yarnBack(n / 7 * 7 + 7)).position(x: 442 * c, y: 274 * c)
        if let aim = Pay.streakGifts.first(where: { $0.days > n && !p.owned.contains($0.collectible) }) {
            words(S.ladderDay(aim.days), 33 * c).lineLimit(1).frame(width: 130 * c).position(x: 559 * c, y: 273 * c)
            gift(aim.days, aim.collectible, c).feltShadow(0.8).position(x: 679 * c, y: 273 * c).accessibilityHidden(true)
        }
    }

    /// The gift ahead is a plain grey shape until it is won.
    @ViewBuilder private func gift(_ days: Int, _ index: Int, _ c: CGFloat) -> some View {
        if days == 3 { Pic("p-cal-mug").frame(width: 90 * c, height: 74 * c) }
        else { Pic("c-" + Content.shared.collectibles[index].id).saturation(0.12).colorMultiply(Color(white: 0.72)).frame(width: 96 * c, height: 96 * c) }
    }

    /// One day of this week: played days are coral with a check, a saved day carries the yarn, today has the gold ring.
    private func day(_ i: Int, _ c: CGFloat) -> some View {
        let p = app.profile, d = today - DayClock.world(forDay: today) + i
        let now = d == today, ok = p.solvedDays.contains(d)
        let saved = !ok && (p.savedDays.contains(d) || (d == today - 1 && p.lastDaily == today - 2 && p.spare > 0 && p.streak > 0))
        let xs: [CGFloat] = [97, 197.5, 297, 397, 497, 597, 695]
        let w: CGFloat = now ? 108 : 82, h: CGFloat = now ? 110 : 78
        return ZStack {
            Pic(now ? "p-cal-today" : ok ? "p-t-coral" : "p-cal-day", stretch: true).frame(width: w * c, height: h * c).feltShadow(0.6)
            words(S.weekLetters[i], 36 * c, .heavy).foregroundStyle(Theme.cream).shadow(color: Color(red: 0.2, green: 0.06, blue: 0.02).opacity(0.65), radius: 1, y: 1)
            if ok || saved { Pic(ok ? "p-i-check" : "p-cal-ball").frame(width: 42 * c, height: 42 * c).offset(x: 32 * c, y: 30 * c) }
        }
        .position(x: xs[i] * c, y: 447 * c)
        .accessibilityElement(children: .ignore).accessibilityLabel(S.weekDays[i] + (ok ? ", " + S.goalDone : now ? ", " + S.todayWord : ""))
    }

    /// One of the seven bonuses: today's is gold in a red frame, the ones already had are darker with a check.
    private func bonus(_ i: Int, _ c: CGFloat) -> some View {
        let p = app.profile, n = i + 1
        let got = n < p.ladderDay || (n == p.ladderDay && p.ladderClaimed), now = n == p.ladderDay, wide = i == 6
        let xs: [CGFloat] = [126, 307, 487.5, 668, 126, 307, 577.5]
        let w: CGFloat = wide ? 347 : now ? 178 : 165, h: CGFloat = now && !wide ? 166 : 152
        let (icon, label) = Self.prize(Profile.ladder[i])
        return ZStack {
            if now && wide { RoundedRectangle(cornerRadius: 34 * c).fill(Color(red: 0.82, green: 0.18, blue: 0.1)).frame(width: 359 * c, height: 164 * c) }
            Pic(wide ? "p-cal-bgift" : now ? "p-cal-bnow" : "p-cal-bday", stretch: true).frame(width: w * c, height: h * c)
            if let icon { Pic(icon).frame(width: 66 * c, height: 64 * c).offset(y: -19 * c) }
            words(label, 30 * c).lineLimit(1).frame(width: (w - 30) * c).offset(y: 40 * c)
        }
        .saturation(got ? 0.75 : 1).colorMultiply(Color(white: got ? 0.8 : 1)).feltShadow(0.6)
        .overlay(alignment: .topTrailing) { if got { Pic("p-i-check").frame(width: 52 * c, height: 52 * c).offset(x: 4 * c, y: -10 * c).transition(.scale) } }
        .position(x: xs[i] * c, y: (i < 4 ? 948 : 1114.5) * c)
        .accessibilityElement(children: .ignore).accessibilityLabel(S.ladderDay(n) + ": " + label + (got ? ", " + S.achClaimed : now ? ", " + S.todayWord : ""))
    }

    /// A bonus's picture and words. The surprise has its present drawn on the felt.
    static func prize(_ p: Profile.LadderPrize) -> (String?, String) {
        switch p {
        case .buttons(let n), .fullHome(let n): return ("p-coin", "\(n)")
        case .hints(let n): return ("p-i-bulb", "\(n) " + (n == 1 ? S.hintOne : S.hintsWord))
        case .checks(let n): return ("p-i-check", "\(n) " + (n == 1 ? S.checkOne : S.checksWord))
        case .collectible: return (nil, S.ladderMystery)
        }
    }
}
#endif
