#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The awards: a felt folder with three tabs that comes up from the bottom edge over the level page (Kelly's mockup, 756 x 1310).
/// Trophies (the 17 achievements) and medals (the 12 long-term goals) each pay one prize when claimed; the nine rosettes carry the
/// day they were won. Pull the folder down, or tap the background, to put it away. Every word and number is live text.
struct AwardsFolder: View {
    enum Shelf: Int, CaseIterable { case trophies, medals, rosettes }
    /// One card, whichever shelf it stands on.
    struct Item: Identifiable {
        let id: String, title: String, detail: String, goal: Int, art: String
        var prize: Achievement?
        var rosette: RosetteAward?
    }

    @Environment(AppModel.self) private var app
    @Environment(\.accessibilityReduceMotion) private var still
    var settled = false                 // pictures for the tests start with the folder already up
    @State var shelf: Shelf = .rosettes
    let close: () -> Void
    @State private var up = false
    @State private var pull: CGFloat = 0
    @State private var order: [Shelf: [Item]] = [:]
    @State private var won: [String: String] = [:]
    @State private var hops: [String: Int] = [:]
    @State private var ufo = false

    private static let teal = Color(red: 0.09, green: 0.28, blue: 0.29)
    private static let cream = Color(red: 0.965, green: 0.875, blue: 0.686)

    /// Trophies and medals: a whole medal (m1 to m9), or a felt circle and what stands on it (1 gold cup, 2 silver, 3 teal, 4 and 5 rosettes, 6 star medal).
    private static let look: [String: String] = [
        "first-stitch": "11",
        "bonus-first": "34",
        "rosette-collector": "45",
        "rosette-royalty": "84",
        "secret-keeper": "56",
        "full-wall": "63",
        "every-message": "51",
        "woolly-hollow-done": "22",
        "seven-worlds": "41",
        "star-stitcher": "36",
        "perfect-quilt": "21",
        "three-days": "73",
        "week-of-purl": "12",
        "home-sweet-home": "25",
        "decorator": "83",
        "no-help-needed": "16",
        "winter-week": "52",
        "hundred-rosettes": "m5",
        "every-rosette": "m9",
        "perfect-world": "m1",
        "perfect-everything": "m8",
        "thirty-days": "m7",
        "hundred-dailies": "m2",
        "year-of-seasons": "m6",
        "button-jar": "86",
        "big-spender": "m4",
        "full-house": "56",
        "collector": "m3",
        "unaided": "26",
    ]

    private func items(_ s: Shelf) -> [Item] {
        switch s {
        case .rosettes: return RosetteAward.all.map { Item(id: $0.id, title: $0.title, detail: $0.detail, goal: $0.goal, art: $0.id, rosette: $0) }
        case .trophies, .medals:
            let main = s == .trophies, ready = Set(app.profile.claimable.map(\.id))
            let all = Achievements.all.filter { ($0.group == .main) == main }
            return (all.filter { ready.contains($0.id) } + all.filter { !ready.contains($0.id) })       // the ones to claim come first
                .map { Item(id: $0.id, title: $0.title, detail: $0.detail, goal: $0.goal, art: Self.look[$0.id] ?? "11", prize: $0) }
        }
    }
    private func waiting(_ s: Shelf) -> Int { s == .rosettes ? 0 : app.profile.claimable.filter { ($0.group == .main) == (s == .trophies) }.count }

    var body: some View {
        GeometryReader { geo in
            let safe = geo.safeAreaInsets.bottom
            let full = CGSize(width: geo.size.width, height: geo.size.height + safe)
            let c: CGFloat = min(full.width / 756, (full.height - safe) / 1350)
            let shown = up || settled
            ZStack(alignment: .bottom) {
                Color(red: 0.03, green: 0.13, blue: 0.15).opacity(shown ? 0.38 : 0)
                    .contentShape(Rectangle()).onTapGesture { away() }.accessibilityLabel(S.goalDone).accessibilityAddTraits(.isButton)
                folder(c, full.height).frame(width: 756 * c, height: 1310 * c, alignment: .topLeading)
                    .offset(y: shown ? -safe - 8 * c + (pull > 0 ? pull : pull / 6) : full.height)
            }
            .frame(width: full.width, height: full.height)
        }
        .ignoresSafeArea(edges: .bottom)
        .overlay { if ufo { UfoMoment { ufo = false } } }
        .onAppear {
            app.update { $0.markAwards() }
            if !settled, let first = app.profile.claimable.first { shelf = first.group == .main ? .trophies : .medals }
            for s in Shelf.allCases { order[s] = items(s) }
            withAnimation(still ? nil : .spring(response: 0.5, dampingFraction: 0.78)) { up = true }
        }
        .accessibilityElement(children: .contain).accessibilityAddTraits(.isModal)
    }

    private func away() {
        if still { close(); return }
        withAnimation(.easeIn(duration: 0.26)) { up = false }
        Task { try? await Task.sleep(nanoseconds: 270_000_000); close() }
    }

    private func drag(_ height: CGFloat) -> some Gesture {
        DragGesture(minimumDistance: 8, coordinateSpace: .global)
            .onChanged { pull = $0.translation.height }
            .onEnded { d in
                let far = d.translation.height > height * 0.14 || (d.translation.height > 24 && d.predictedEndTranslation.height > height * 0.3)
                if far { away() } else { withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { pull = 0 } }
            }
    }

    private func words(_ s: String, _ size: CGFloat, _ weight: Font.Weight = .bold, lines: Int = 1) -> some View {
        Text(s).font(.system(size: size, weight: weight, design: .rounded)).lineLimit(lines).minimumScaleFactor(0.5)
    }

    private func folder(_ c: CGFloat, _ height: CGFloat) -> some View {
        let list = order[shelf] ?? items(shelf), long = list.count > 9
        return ZStack(alignment: .topLeading) {
            ForEach(Shelf.allCases.filter { $0 != shelf }, id: \.self) { tab($0, c) }
            RoundedRectangle(cornerRadius: 30 * c).fill(Color(red: 0.055, green: 0.267, blue: 0.278).shadow(.inner(color: .black.opacity(0.5), radius: 14 * c)))
                .frame(width: 708 * c, height: 1182 * c).position(x: 378 * c, y: 703 * c)
            Group {
                if long && !settled { ScrollView(showsIndicators: false) { grid(list, c) } } else { grid(list, c).frame(height: 1160 * c, alignment: .top) }
            }
            .frame(width: 684 * c, height: 1160 * c).clipShape(RoundedRectangle(cornerRadius: 22 * c)).position(x: 378 * c, y: 702 * c)
            .highPriorityGesture(drag(height), including: long ? .subviews : .all)                // a long list scrolls; the tabs still pull the folder down
            Pic("p-aw-frame", stretch: true) { RoundedRectangle(cornerRadius: 34 * c).stroke(Theme.teal, lineWidth: 30 * c) }
                .frame(width: 740 * c, height: 1213 * c).position(x: 378 * c, y: 702.5 * c).allowsHitTesting(false).accessibilityHidden(true)
            tab(shelf, c)
        }
        .simultaneousGesture(drag(height), including: long ? .gesture : .subviews)
        .foregroundStyle(Ink.brown)
    }

    private func tab(_ s: Shelf, _ c: CGFloat) -> some View {
        let on = s == shelf, n = waiting(s)
        let names = [S.awTrophies, S.awMedals, S.awRosettes], i = CGFloat(s.rawValue)
        return Button { shelf = s } label: {
            Pic(on ? "p-aw-tabon" : "p-aw-tab", stretch: true) { Capsule().fill(on ? Theme.cream : Theme.teal) }
                .frame(width: (on ? 254 : 252) * c, height: (on ? 106 : 100) * c)
                .overlay {
                    HStack(spacing: 10 * c) {
                        Pic("p-aw-i\(s.rawValue + 1)").frame(width: 54 * c, height: 58 * c)
                        words(names[s.rawValue], 32 * c, .heavy).foregroundStyle(on ? Self.teal : Self.cream).fixedSize()
                    }
                    .padding(.bottom, 6 * c)
                }
                .overlay(alignment: .topTrailing) {
                    if n > 0 {
                        words("\(n)", 24 * c, .heavy).foregroundStyle(.white).frame(minWidth: 40 * c, minHeight: 40 * c)
                            .background(Capsule().fill(Theme.stitch)).overlay(Capsule().stroke(Self.cream, lineWidth: 3 * c)).offset(x: -2 * c, y: -14 * c)
                    }
                }
        }
        .buttonStyle(SquashStyle())
        .accessibilityLabel(names[s.rawValue] + (n > 0 ? ", \(n) " + S.achReady : "")).accessibilityAddTraits(on ? .isSelected : [])
        .position(x: (146 + 232 * i) * c, y: (on ? 53 : 52) * c)
    }

    private func grid(_ list: [Item], _ c: CGFloat) -> some View {
        LazyVGrid(columns: Array(repeating: GridItem(.fixed(214 * c), spacing: 8 * c), count: 3), spacing: 9 * c) {
            ForEach(list) { card($0, c) }
        }
        .padding(.vertical, 13 * c)
    }

    private func card(_ k: Item, _ c: CGFloat) -> some View {
        let p = app.profile, day = p.stats.on?[k.id]
        let got = k.prize.map { p.progress($0) } ?? k.rosette.map { p.progress($0) } ?? 0
        let has = day != nil || got >= k.goal, ready = has && k.prize.map { !p.isClaimed($0) } ?? false
        return ZStack(alignment: .topLeading) {
            Pic(has ? "p-aw-card" : "p-aw-cardx", stretch: true) { RoundedRectangle(cornerRadius: 26 * c).fill(Theme.cream) }.frame(width: 214 * c, height: 368 * c).accessibilityHidden(true)
            badge(k.art, has, c).frame(width: 196 * c, height: 199 * c)
                .keyframeAnimator(initialValue: CGFloat(1), trigger: hops[k.id] ?? 0) { v, s in v.scaleEffect(s) } keyframes: { _ in
                    SpringKeyframe(1.18, duration: 0.16); SpringKeyframe(0.96, duration: 0.16); SpringKeyframe(1, duration: 0.18)
                }
                .position(x: 107 * c, y: 115 * c).accessibilityHidden(true)
            words(k.title, 30 * c, .heavy).foregroundStyle(Self.teal).frame(width: 188 * c, height: 36 * c).position(x: 107 * c, y: 236 * c)
            words(won[k.id].map { S.awGot($0) } ?? k.detail.replacingOccurrences(of: "-day", with: "\u{2011}day"), 21 * c, .semibold, lines: 2).multilineTextAlignment(.center)
                .frame(width: 186 * c, height: 48 * c).position(x: 107 * c, y: 278 * c)
            Group {
                if ready, let a = k.prize { claimBar(a, c) } else if has { date(day ?? 0, c) } else { progress(got, k.goal, c) }
            }
            .position(x: 107 * c, y: 328 * c)
        }
        .frame(width: 214 * c, height: 368 * c)
        .accessibilityElement(children: ready ? .contain : .combine)
    }

    /// Her whole rosettes and medals are one picture; a trophy is a circle, the cup on it, and a padlock until it is won.
    @ViewBuilder private func badge(_ art: String, _ has: Bool, _ c: CGFloat) -> some View {
        if art.hasPrefix("r") || art.hasPrefix("m") {
            Pic("p-aw-" + art + (has ? "" : "x"))
        } else {
            let thing = Int(String(art.suffix(1))) ?? 1, shown = has ? thing : (thing < 4 ? 7 : thing < 6 ? 8 : 9)
            ZStack {
                Pic("p-aw-d" + (has ? String(art.prefix(1)) : "7")).frame(width: 190 * c, height: 190 * c)
                Pic("p-aw-c\(shown)").frame(width: 180 * c, height: (thing < 4 ? 142 : 152) * c)
                    .shadow(color: Color(red: 0.2, green: 0.09, blue: 0.03).opacity(0.5), radius: 3 * c, y: 4 * c)
            }
            .frame(width: 196 * c, height: 199 * c)
            .overlay(alignment: .bottomTrailing) {
                if !has {
                    Pic("p-aw-lock").frame(width: 62 * c, height: 78 * c).shadow(color: .black.opacity(0.45), radius: 2 * c, y: 3 * c).padding(4 * c)
                } else if thing < 4 {
                    Pic("p-aw-spark").frame(width: 46 * c, height: 26 * c).padding(.trailing, 16 * c).padding(.bottom, 36 * c)
                }
            }
        }
    }

    private func claimBar(_ a: Achievement, _ c: CGFloat) -> some View {
        let (pic, text) = prize(a.payout)
        return Button { claim(a) } label: {
            Pic("p-cal-claim", stretch: true) { Capsule().fill(Theme.stitch) }
                .overlay {
                    HStack(spacing: 7 * c) {
                        words(S.achClaim, 25 * c, .heavy); Pic(pic).frame(width: 38 * c, height: 36 * c)
                        if let text { words(text, 25 * c, .heavy) }
                    }
                    .foregroundStyle(Ink.brown).padding(.horizontal, 8 * c)
                }
                .frame(width: 178 * c, height: 52 * c).feltShadow(0.5)
        }
        .buttonStyle(SquashStyle()).accessibilityLabel(S.achClaim + ": " + a.title + ", " + describe(a.payout))
    }

    private func date(_ day: Int, _ c: CGFloat) -> some View {
        Pic("p-aw-date", stretch: true) { Capsule().fill(Theme.stitch) }.frame(width: 178 * c, height: 47 * c)
            .overlay(alignment: .leading) {
                words(day > 0 ? Self.format.string(from: Date(timeIntervalSince1970: Double(day) * 86400)) : S.awEarned, 23 * c)
                    .foregroundStyle(Color(red: 0.16, green: 0.08, blue: 0.06)).frame(width: 121 * c).offset(x: 46 * c)
            }
    }
    private static let format: DateFormatter = {
        let f = DateFormatter(); f.locale = Locale(identifier: "en_US"); f.timeZone = TimeZone(identifier: "UTC"); f.dateFormat = "MMM dd, yyyy"; return f
    }()

    private func progress(_ got: Int, _ goal: Int, _ c: CGFloat) -> some View {
        let n = min(got, goal), w = 172 * c
        return ZStack(alignment: .leading) {
            Pic("p-aw-track", stretch: true) { Capsule().fill(Color(red: 0.75, green: 0.69, blue: 0.55)) }.frame(width: w, height: 36 * c)
            Pic("p-aw-fill", stretch: true) { Theme.stitch }.frame(width: w - 8 * c, height: 28 * c)
                .mask(alignment: .leading) { Capsule().frame(width: n == 0 ? 0 : (w - 8 * c) * max(0.14, CGFloat(n) / CGFloat(max(1, goal)))) }
                .padding(.leading, 4 * c)
            words("\(n.formatted()) / \(goal.formatted())", (goal > 999 ? 19 : 24) * c).foregroundStyle(Color(red: 0.16, green: 0.08, blue: 0.06))
                .frame(width: 150 * c)
        }
        .frame(width: w, height: 36 * c)
        .overlay(alignment: .trailing) { Pic("p-aw-ball").frame(width: 42 * c, height: 50 * c).offset(x: 14 * c).accessibilityHidden(true) }
    }

    private func claim(_ a: Achievement) {
        var paid: AchievementClaim?
        app.update { paid = $0.claim(a.id) }
        guard let paid else { return }
        app.sfx(.coin); won[a.id] = describe(paid.payout); hops[a.id, default: 0] += 1
        if a.id == "collector" && !paid.wasOwned { ufo = true }
    }

    private func prize(_ p: Achievement.Payout) -> (String, String?) {
        switch p {
        case .buttons(let n): return ("p-coin", "\(n)")
        case .hints(let n): return ("p-i-bulb", "\(n)")
        case .checks(let n): return ("p-i-check", "\(n)")
        case .collectible(let c): return ("c-" + Content.shared.collectibles[c].id, nil)
        }
    }

    private func describe(_ p: Achievement.Payout) -> String {
        switch p {
        case .buttons(let n): return "\(n) \(S.buttonsWord)"
        case .hints(let n): return "\(n) " + (n == 1 ? S.hintOne : S.hintsWord)
        case .checks(let n): return "\(n) " + (n == 1 ? S.checkOne : S.checksWord)
        case .collectible(let c): return Content.shared.collectibles[c].name
        }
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
