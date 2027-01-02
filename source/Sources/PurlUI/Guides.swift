#if canImport(SwiftUI)
import SwiftUI
import PurlCore

private let wood = Color(red: 0.78, green: 0.55, blue: 0.30)

// MARK: the tutorial card (Kelly's mockup)

/// One card for every tutorial in the game: Purl peeking over the felt, three numbered lines and the red button. It slides up over the
/// level and stays joined to the bottom edge. Only the words change, and every word is live text.
struct TutorialPage: View {
    let title: String
    let lines: [String]
    let go: String
    var row: ((Int, CGFloat) -> AnyView)?     // the clipboard draws its own lines
    var dismiss: (() -> Void)?          // set when tapping outside the card may close it
    var settled = false                 // pictures for the tests start with the card already up
    let done: () -> Void
    @State private var up = false
    @Environment(\.accessibilityReduceMotion) private var still

    var body: some View {
        GeometryReader { geo in
            let k = TutorialPage.unit(geo.size), shown = up || settled
            ZStack(alignment: .bottom) {
                Color(red: 0.03, green: 0.13, blue: 0.15).opacity(shown ? 0.38 : 0).ignoresSafeArea()
                    .contentShape(Rectangle()).onTapGesture { if let dismiss { close(then: dismiss) } }
                card(k).frame(width: min(1540 * k, geo.size.width - 24 * k))
                    .offset(y: shown ? 72 * k : geo.size.height)
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .bottom)
        }
        .ignoresSafeArea(edges: .bottom)
        .contentShape(Rectangle())
        .onAppear { withAnimation(still ? nil : .spring(response: 0.5, dampingFraction: 0.78).delay(0.25)) { up = true } }
        .accessibilityElement(children: .contain).accessibilityAddTraits(.isModal)
    }

    /// The card goes back down, then the level starts.
    private func close(then next: @escaping () -> Void) {
        if still { next(); return }
        withAnimation(.easeIn(duration: 0.25)) { up = false }
        Task { try? await Task.sleep(nanoseconds: 260_000_000); next() }
    }

    /// Points for one pixel of the mockup; larger on a phone, so the words stay readable.
    static func unit(_ s: CGSize) -> CGFloat {
        if s.width < 600 && s.height > s.width { return min(s.width / 1130, s.height / 2000) }
        return min(s.width / 1728, s.height / (s.height < 500 ? 1620 : 2050))
    }

    private func card(_ k: CGFloat) -> some View {
        FeltCard(title: title, go: go, k: k, action: { close(then: done) }) {
            VStack(alignment: .leading, spacing: 26 * k) {
                ForEach(0..<lines.count, id: \.self) { i in if let row { row(i, k) } else { line(i, k) } }
            }
            .frame(maxWidth: .infinity, alignment: .leading).padding(.top, 40 * k)
        }
    }

    private func line(_ i: Int, _ k: CGFloat) -> some View {
        HStack(spacing: 30 * k) {
            Pic("p-tu-n\(i + 1)").frame(width: 134 * k, height: 134 * k).feltShadow(0.6).accessibilityHidden(true)
            Text(lines[i]).font(.system(size: 60 * k, weight: .semibold, design: .rounded)).fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }
}

/// Kelly's felt card with Purl on its top edge, her name tag and the red felt button. The tutorials, the goals and the finished-puzzle
/// card are all this one. `k` is the points for one pixel of the mockup (`TutorialPage.unit`).
struct FeltCard<Inside: View>: View {
    let title: String, go: String
    let k: CGFloat
    var waving = false                  // the sitting cat with one paw up, for a finished puzzle
    let action: () -> Void
    @ViewBuilder var inside: Inside

    var body: some View {
        VStack(spacing: 0) {
            Text(title).font(.system(size: 100 * k, weight: .heavy, design: .rounded)).multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true).accessibilityAddTraits(.isHeader)
            inside
            Button(action: action) {
                Pic("p-tu-btn", stretch: true) { Capsule().fill(Theme.stitch) }.aspectRatio(907.0 / 159.0, contentMode: .fit)
                    .overlay {
                        Text(go).font(.system(size: 80 * k, weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream)
                            .shadow(color: Color(red: 0.43, green: 0.08, blue: 0.02).opacity(0.6), radius: 1, x: 0, y: 1)
                    }
            }
            .buttonStyle(SquashStyle()).feltShadow(1).padding(.top, 50 * k)
        }
        .foregroundStyle(Ink.brown)
        .padding(.horizontal, 88 * k).padding(.top, 215 * k).padding(.bottom, 160 * k)
        .background { NineSlice(name: "p-tu-card", cap: 80, scale: 1 / (1.545 * k)).feltShadow(1.4) }
        .overlay(alignment: .top) {
            ZStack {
                Pic(waving ? "h-cat" : "p-tu-cat").frame(width: 376 * k, height: 352 * k).feltShadow(0.9).offset(x: -22 * k)
                Pic("p-tu-tag").frame(width: 312 * k, height: 194 * k).feltShadow(0.9).offset(x: 311 * k, y: -17 * k)     // her name never changes, so the tag is Kelly's picture as drawn
            }
            .offset(y: -162 * k).accessibilityHidden(true)
        }
    }
}

/// A finished puzzle: the felt card comes up from the bottom edge over the board, with Purl waving.
struct FinishedCard<Inside: View>: View {
    let title: String, go: String
    var settled = false                 // pictures for the tests start with the card already up
    let action: () -> Void
    @ViewBuilder var inside: (CGFloat) -> Inside
    @State private var up = false
    @Environment(\.accessibilityReduceMotion) private var still

    var body: some View {
        GeometryReader { geo in
            let k = TutorialPage.unit(geo.size), shown = up || settled
            FeltCard(title: title, go: go, k: k, waving: true, action: action) { inside(k) }
                .frame(width: min(1540 * k, geo.size.width - 24 * k))
                .offset(y: shown ? 72 * k : geo.size.height)
                .frame(width: geo.size.width, height: geo.size.height, alignment: .bottom)
        }
        .ignoresSafeArea(edges: .bottom)
        .contentShape(Rectangle())
        .onAppear { withAnimation(still ? nil : .spring(response: 0.5, dampingFraction: 0.78)) { up = true } }
        .accessibilityElement(children: .contain).accessibilityAddTraits(.isModal)
    }
}

/// The row of rewards on a finished card: the buttons earned, and what comes next.
struct Earnings: View {
    let buttons: Int, note: String, k: CGFloat
    var body: some View {
        HStack(spacing: 50 * k) {
            HStack(spacing: 20 * k) {
                Pic("p-coin").frame(width: 132 * k, height: 132 * k).feltShadow(0.6)
                Text("+\(buttons)").font(.system(size: 72 * k, weight: .heavy, design: .rounded))
            }
            .accessibilityElement(children: .ignore).accessibilityLabel(S.earned(buttons))
            if !note.isEmpty { Text(note).font(.system(size: 56 * k, weight: .bold, design: .rounded)).fixedSize(horizontal: false, vertical: true) }
        }
        .padding(.top, 36 * k)
    }
}

/// Today's goals: what the clipboard opens. The same felt card, with the day's three tasks, and a Claim button on each finished one.
/// After a win it comes up by itself (`before` is the clipboard as it was): then the tick is stamped and the Claim button pops in.
struct GoalsCard: View {
    @Environment(AppModel.self) private var app
    @Environment(\.accessibilityReduceMotion) private var still
    var before: DayGoals?
    var settled = false
    let daily: () -> Void
    let close: () -> Void
    @State private var ticked = false

    private var day: Int { DayClock.dayNumber() }
    private var waiting: Bool { before != nil && !ticked && !settled }

    var body: some View {
        let play = before == nil && !app.profile.goalsDone(on: day)[0]
        TutorialPage(title: S.goalsTitle, lines: [S.goalDaily, S.goalLevels, S.goalEarly], go: play ? S.goalsGo : S.goalsClose,
                     row: { i, k in AnyView(row(i, k)) }, dismiss: close, settled: settled, done: play ? daily : close)
            .task {
                guard let before, !settled else { return }
                let fresh = zip(before.done, app.profile.goals(on: day).done).contains { !$0 && $1 }
                try? await Task.sleep(nanoseconds: still ? 300_000_000 : 950_000_000)
                guard !Task.isCancelled else { return }
                withAnimation(still ? nil : .spring(response: 0.36, dampingFraction: 0.5)) { ticked = true }
                app.sfx(fresh ? .good : .tap)
            }
    }

    private func row(_ i: Int, _ k: CGFloat) -> some View {
        let now = app.profile.goals(on: day), g = waiting ? before! : now
        let done = waiting ? g.done[i] : app.profile.goalsDone(on: day)[i], ready = !waiting && now.ready.contains(i)
        let prize = i == 1 ? "1 " + S.checkOne : "1 " + S.hintOne, pic = i == 1 ? "p-i-check" : "p-i-bulb"
        return HStack(spacing: 30 * k) {
            ZStack {
                Pic("p-tu-n\(i + 1)").opacity(done ? 0 : 1).scaleEffect(done ? 0.2 : 1)
                Pic("n-check").opacity(done ? 1 : 0).scaleEffect(done ? 1 : 2.4).rotationEffect(.degrees(done ? 0 : -30))
            }
            .frame(width: 134 * k, height: 134 * k).feltShadow(0.6).accessibilityHidden(true)
            Text(done ? [S.goalDailyShort, S.goalLevelsShort, S.goalEarlyShort][i] : [S.goalDaily, S.goalLevels, S.goalEarly][i])
                .font(.system(size: 60 * k, weight: .semibold, design: .rounded)).fixedSize(horizontal: false, vertical: true)
                .accessibilityValue(done ? S.goalDone : "").contentTransition(.identity)
            Spacer(minLength: 0)
            if ready {
                Button { claim(i) } label: {
                    Pic("p-cal-claim", stretch: true) { Capsule().fill(Theme.stitch) }.frame(width: 330 * k, height: 128 * k)
                        .overlay {
                            HStack(spacing: 16 * k) {
                                Text(S.achClaim).font(.system(size: 62 * k, weight: .heavy, design: .rounded)); Pic(pic).frame(width: 70 * k, height: 84 * k)
                            }
                        }
                }
                .buttonStyle(SquashStyle()).feltShadow(0.7).accessibilityLabel(S.achClaim + " " + prize).transition(.scale)
            } else if done {
                HStack(spacing: 10 * k) { Text("+1"); Pic(pic).frame(width: 74 * k, height: 88 * k) }
                    .font(.system(size: 62 * k, weight: .heavy, design: .rounded)).accessibilityElement(children: .ignore).accessibilityLabel(prize).transition(.scale)
            } else if i == 1 {
                Text("\(g.levels) / \(DayGoals.levelsNeeded)").font(.system(size: 62 * k, weight: .heavy, design: .rounded)).fixedSize()
                    .id(g.levels).transition(.scale)
            }
        }
        .accessibilityElement(children: ready ? .contain : .combine)
    }

    private func claim(_ i: Int) {
        var paid = false
        withAnimation(still ? nil : .spring(response: 0.34, dampingFraction: 0.55)) { app.update { paid = $0.claimGoal(i, day: day) } }
        if paid { app.sfx(.coin) }
    }
}

/// The page a world opens with the first time it is played.
struct WorldsTutorial: View {
    let world: Int
    var settled = false
    let finish: () -> Void
    static func id(_ world: Int) -> String { world < 1 ? Seen.worldsTutorial : Seen.world(world) }
    var body: some View {
        let t = S.worldTip(max(0, world))
        TutorialPage(title: t[0], lines: Array(t[1...3]), go: t[4], settled: settled, done: finish)
    }
}

/// The first secret message: two pages of the same look. In a later world, one page with what is different there.
struct SecretIntro: View {
    var settled = false
    var twist = 0                       // the world whose page to show (0 is the first two pages)
    let finish: () -> Void
    @State private var page = 0
    var body: some View {
        if twist > 0 {
            let t = S.messageTip(twist)
            TutorialPage(title: t[0], lines: Array(t[1...3]), go: S.tutStart, settled: settled, done: finish)
        } else if page == 0 {
            TutorialPage(title: S.introTitle, lines: [S.introSealed, S.introOpen, S.introHoop], go: S.tutNext, settled: settled) { page = 1 }.id(0)
        } else {
            TutorialPage(title: S.introKey, lines: [S.keyFind, S.keyTap, S.keyFills], go: S.tutStart, settled: settled, done: finish).id(1)
        }
    }
}

// MARK: envelope and hoop

/// A drawn envelope: cream felt, a dashed stitch, a red button seal. The flap swings open.
struct EnvelopeShape: View {
    var open: Bool
    var body: some View {
        ArtImage(name: "secret-envelope") {
            ZStack {
                RoundedRectangle(cornerRadius: 14).fill(Theme.cream).frame(width: 190, height: 120)
                RoundedRectangle(cornerRadius: 14).inset(by: 5).stroke(Theme.stitch, style: StrokeStyle(lineWidth: 2, dash: [6, 4])).frame(width: 190, height: 120)
                Triangle().fill(Theme.cream.opacity(1)).rotationEffect(.degrees(180)).frame(width: 190, height: 62)
                    .overlay(Triangle().stroke(Theme.stitch, style: StrokeStyle(lineWidth: 2, dash: [6, 4])).rotationEffect(.degrees(180)))
                    .rotation3DEffect(.degrees(open ? 170 : 0), axis: (x: 1, y: 0, z: 0), anchor: .top)
                    .offset(y: -29)
                Circle().fill(Theme.stitch).frame(width: 32, height: 32).overlay(Image(systemName: "xmark").font(.system(size: 14, weight: .bold)).foregroundStyle(Theme.cream))
                    .offset(y: open ? -70 : 2).opacity(open ? 0 : 1)
            }
        }
        .frame(width: 200, height: 140)
    }
}

/// An embroidery hoop: a wooden ring round plain cloth, with a brass screw at the top.
struct HoopShape<Content: View>: View {
    var size: CGFloat = 150
    @ViewBuilder var content: Content
    var body: some View {
        ArtImage(name: "hoop-blank") {
            ZStack {
                Circle().fill(Theme.cream)
                Circle().stroke(wood, lineWidth: size * 0.07)
                RoundedRectangle(cornerRadius: 3).fill(Theme.gold).frame(width: size * 0.16, height: size * 0.07).offset(y: -size / 2)
            }
        }
        .frame(width: size, height: size)
        .overlay { content }
    }
}

// MARK: Hang it up (storyboard: Hang It Up Ceremony)

/// The celebration for a finished secret message: the hoop shows the phrase, Purl lifts it, it hangs on the wall
/// with the others from its world, buttons burst out. A tap skips to the end; Reduce Motion goes straight there.
struct HangItUp: View {
    let model: SecretModel
    let done: () -> Void
    @Environment(AppModel.self) private var app
    @Environment(\.accessibilityReduceMotion) private var still
    @Namespace private var ns
    @State private var stage = 0
    @State private var burst = false

    private var phrase: [String] { model.puzzle.m.message.display }
    private var world: Int { model.puzzle.m.message.world }
    private var mine: Int { model.index % 10 }

    var body: some View {
        ZStack {
            Theme.deepTeal.ignoresSafeArea()
            VStack(spacing: 18) {
                Text(S.hangCaptions[min(stage, 3)]).font(.system(.title3, design: .rounded, weight: .heavy)).foregroundStyle(Theme.cream).frame(minHeight: 28)
                if stage < 2 { bigHoop.matchedGeometryEffect(id: "hoop", in: ns) } else { wall }
                PurlStandIn().scaleEffect(0.8).offset(y: stage == 1 ? -14 : 0).frame(height: 90)
                if stage >= 3 {
                    Pic("rope-knot").frame(width: 48, height: 48).accessibilityHidden(true)           // tied off: the message is hung
                        .transition(.scale)
                    if let a = model.award { Text(S.earned(a.buttons)).font(.system(.title2, design: .rounded, weight: .heavy)).foregroundStyle(Theme.gold) }
                    HStack(spacing: 6) { ForEach(0..<4, id: \.self) { i in StarPic(on: i < (model.award?.stars ?? model.puzzle.shone), size: 34) } }
                        .accessibilityLabel(S.starsOf(model.award?.stars ?? model.puzzle.shone))
                    Button(S.msgDone, action: done).buttonStyle(.borderedProminent).controlSize(.large)
                } else {
                    Button(S.skip) { finishNow() }.buttonStyle(.bordered).tint(Theme.cream)
                }
            }
            .padding(20)
            if burst { Burst() }
        }
        .contentShape(Rectangle()).onTapGesture { if stage < 3 { finishNow() } }
        .task { await play() }
    }

    func play() async {
        if still { finishNow(); return }
        for next in 1...3 {
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            if stage >= next { return }
            withAnimation(.spring(duration: 0.8)) { stage = next }
            if next == 3 { burst = true }
        }
    }

    func finishNow() { withAnimation(still ? nil : .spring(duration: 0.5)) { stage = 3 }; burst = !still }

    var bigHoop: some View {
        HoopShape(size: 250) {
            VStack(spacing: 4) { ForEach(Array(phrase.enumerated()), id: \.offset) { _, l in Text(l).font(.system(size: 20, weight: .semibold, design: .serif)).foregroundStyle(Theme.ink) } }
                .multilineTextAlignment(.center).padding(40)
        }
        .rotationEffect(.degrees(stage == 1 ? -6 : 0)).offset(y: stage == 1 ? -16 : 0)
        .accessibilityLabel(phrase.joined(separator: " "))
    }

    /// The world's wall: ten hoops, the ones already hung filled in, the new one landing in its slot.
    var wall: some View {
        let read = app.profile.messages
        return LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 5), spacing: 12) {
            ForEach(0..<10, id: \.self) { k in
                let hung = read[world * 10 + k] > 0
                if k == mine {
                    HoopShape(size: 56) { Text("\(k + 1)").font(.system(.headline, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink) }
                        .matchedGeometryEffect(id: "hoop", in: ns).scaleEffect(stage >= 3 ? 1.15 : 1)
                } else if hung {
                    HoopShape(size: 56) { Text("\(k + 1)").font(.system(.headline, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink) }
                } else {
                    Circle().stroke(Theme.cream.opacity(0.5), style: StrokeStyle(lineWidth: 2, dash: [4, 4])).frame(width: 56, height: 56)
                }
            }
        }
        .padding(.horizontal, 6)
        .accessibilityElement(children: .ignore).accessibilityLabel(S.hangWall)
    }
}

/// The celebration: Kelly's felt yarn balls, flowers and buttons burst up from the middle, turn over and fall off the screen.
struct Burst: View {
    var count = 30
    var at: Double?                       // pictures for the tests stop it here
    @State private var began = Date()
    @State private var over = false
    private static let felt = ["red", "button", "gold", "flower", "teal", "plum", "button", "violet"]

    var body: some View {
        GeometryReader { geo in
            TimelineView(.animation(minimumInterval: nil, paused: over || at != nil)) { tl in
                let t = at ?? tl.date.timeIntervalSince(began), k = min(geo.size.width, 560) / 390
                ZStack {
                    if !over { ForEach(0..<count, id: \.self) { i in piece(i, t, k).position(x: geo.size.width / 2, y: geo.size.height * 0.39) } }
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false).accessibilityHidden(true)
        .onAppear { began = Date() }
        .task { try? await Task.sleep(nanoseconds: 2_400_000_000); over = true }
    }

    private func piece(_ i: Int, _ t: Double, _ k: CGFloat) -> some View {
        let name = Self.felt[i % 8], size: CGFloat = (name == "button" ? 20 : 26) + CGFloat(i * 7 % 5) * 4
        let angle = -Double.pi / 2 + (Double(i * 61 % 100) / 100 - 0.5) * 2.7, push = 150 + Double(i * 37 % 100) * 1.9
        let x = cos(angle) * push, y = sin(angle) * push, turn = (i % 2 == 0 ? -1.0 : 1.0) * Double(200 + i * 53 % 300)
        let u = min(1, max(0, (t - Double(i % 6) * 0.022) / (1.5 + Double(i * 29 % 7) * 0.09)))
        let up = min(1, u / 0.4), rise = 1 - pow(1 - up, 3), down = max(0, (u - 0.4) / 0.6), fall = down * down
        let scale = 0.2 + 0.8 * rise, dx = x * (0.75 * rise + 0.5 * down), dy = y * rise + 640 * fall
        return Pic("p-ft-" + name).frame(width: size * k, height: size * k)
            .scaleEffect(CGFloat(scale)).rotationEffect(.degrees(turn * 0.5 * (rise + down))).offset(x: CGFloat(dx) * k, y: CGFloat(dy) * k)
            .opacity(u <= 0 || u >= 1 ? 0 : min(1, (1 - u) / 0.18))
    }
}

// MARK: policies, in full

/// The full privacy and purchase text, shown on screen. The wording comes from POLICIES.md (see tools/sync-policies.py).
struct PoliciesCard: View {
    private var lines: [String] {
        guard let url = Bundle.module.url(forResource: "Policies", withExtension: "md"), let text = try? String(contentsOf: url, encoding: .utf8) else { return [] }
        return text.components(separatedBy: "\n")
    }
    var body: some View {
        StitchedCard {
            VStack(alignment: .leading, spacing: 8) {
                ForEach(Array(lines.enumerated()), id: \.offset) { _, l in row(l) }
            }
            .frame(maxWidth: .infinity, alignment: .leading).foregroundStyle(Theme.ink)
        }
    }

    @ViewBuilder func row(_ l: String) -> some View {
        if l.hasPrefix("## ") { Text(String(l.dropFirst(3))).font(.system(.headline, design: .rounded, weight: .heavy)).padding(.top, 6).accessibilityAddTraits(.isHeader) }
        else if l.hasPrefix("# ") { Text(String(l.dropFirst(2))).font(.system(.title3, design: .rounded, weight: .heavy)).accessibilityAddTraits(.isHeader) }
        else if l.hasPrefix("- ") { Text(md(String(l.dropFirst(2)))).font(.system(.subheadline, design: .rounded)) }
        else if !l.trimmingCharacters(in: .whitespaces).isEmpty { Text(md(l)).font(.system(.subheadline, design: .rounded)) }
    }

    func md(_ s: String) -> AttributedString { (try? AttributedString(markdown: s)) ?? AttributedString(s) }
}
#endif
