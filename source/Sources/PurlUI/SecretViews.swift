#if canImport(SwiftUI)
import SwiftUI
import Observation
import PurlCore

@Observable
final class SecretModel {
    var puzzle: SecretPuzzle
    var outKind: PlayModel.Kind = .hint
    var outOf = false
    var award: (stars: Int, buttons: Int)?
    var dailyAward: DailyAward?
    let index: Int
    let daily: MessageDailyPlan?
    private let app: AppModel

    init?(app: AppModel, index: Int) {
        guard app.profile.canRead(message: index) else { return nil }
        self.app = app; self.index = index; daily = nil
        puzzle = SecretPuzzle(Content.shared.messages[index])
    }

    /// Today's Secret Messages daily: an extra message, with a fresh key.
    init?(app: AppModel, daily plan: MessageDailyPlan) {
        guard !plan.isDone(app.profile) else { return nil }
        self.app = app; index = plan.source; daily = plan
        puzzle = plan.puzzle()
    }

    private func settle() {
        guard puzzle.state.won, award == nil, dailyAward == nil else { return }
        if let daily { app.update { dailyAward = $0.finishMessageDaily(daily, puzzle: puzzle) } }
        else { app.update { award = $0.finishMessage(index, puzzle: puzzle) } }
    }
    private var run = 0     // letters placed in a row: the notes climb the scale

    // MARK: movement, the same as in a level (see PlayModel): clock times, so the next letter never cuts a dance short
    private(set) var lands: [Int: Date] = [:], words: [Int: Date] = [:], opens: [Int: Date] = [:]
    private(set) var busy = false
    private(set) var giggling: Int?
    private(set) var giggledAt: Date?
    @ObservationIgnored var still = false
    @ObservationIgnored private var touched = Date()
    @ObservationIgnored private var until = Date.distantPast
    /// The card waits until the last word has danced.
    var finished: Bool { puzzle.state.won && !busy }

    @MainActor private func act(from old: SecretPuzzle) {
        touched = Date()
        let new = puzzle, now = Date(), on = new.locked(), cells = new.m.cells
        lands = lands.filter { new.value(cells[$0.key].c) != nil }
        words = words.filter { w in cells.allSatisfy { $0.word != w.key || on.contains($0.c) } }
        guard !still, !PlayModel.pictures else { return }
        let c = SecretChoreography.plan(from: old, to: new); guard c.length > 0 else { return }
        for (k, t) in c.lands { lands[k] = now.addingTimeInterval(t) }
        for (w, t) in c.words { words[w] = now.addingTimeInterval(t) }
        for (k, t) in c.opens { opens[k] = now.addingTimeInterval(t) }
        until = max(until, now.addingTimeInterval(c.length + 0.1)); guard !busy else { return }
        busy = true
        Task { @MainActor [weak self] in
            while let end = self?.until, end > Date() { try? await Task.sleep(nanoseconds: UInt64(max(0.02, end.timeIntervalSinceNow) * 1_000_000_000)) }
            self?.busy = false
        }
    }
    func dancing(_ k: Int, place: Int, _ now: Date) -> TilePose {
        guard busy, let t = words[puzzle.m.cells[k].word] else { return .rest }
        let key = Content.shared.worlds[puzzle.m.world].id
        return TilePose.dancing(key, now.timeIntervalSince(t) - Double(place) * Choreography.beat)
    }
    /// Called once a second: after a quiet moment one square after another giggles.
    @MainActor func idle(now: Date = Date()) {
        guard !puzzle.state.won, now.timeIntervalSince(touched) > 4, now.timeIntervalSince(giggledAt ?? .distantPast) > 1.8 else { return }
        let all = puzzle.m.cells.indices.filter { $0 != giggling && puzzle.m.cells[$0].c != puzzle.state.sel }
        giggling = all.randomElement(); giggledAt = now
    }
    @MainActor private func finishSound(_ wasWon: Bool) {
        guard puzzle.state.won, !wasWon else { return }
        app.sfx(.win)
        if (award?.stars ?? 0) >= 3 { app.sfx(.rosette) }
    }

    @MainActor func type(_ ch: Character) {
        let was = puzzle.state.won, before = puzzle.state.val, old = puzzle
        puzzle.put(ch); act(from: old); settle()
        if puzzle.state.val != before { app.sfx(.put, index: run); run += 1 }
        finishSound(was)
    }
    @MainActor func select(_ c: Character) { touched = Date(); puzzle.select(c); app.sfx(.tap) }
    @MainActor func erase() { let old = puzzle; puzzle.erase(); act(from: old); app.sfx(.undo); run = 0 }
    @MainActor func undo() { let old = puzzle; puzzle.undo(); act(from: old); app.sfx(.undo); run = 0 }
    @MainActor func hint() {
        guard !puzzle.state.won else { return }
        var spent = false
        let was = puzzle.state.won
        app.update { spent = $0.useHint() }
        if !spent { outKind = .hint; outOf = true; return }
        let old = puzzle; puzzle.hint(); act(from: old); settle(); app.sfx(.hint); finishSound(was)
    }
    @MainActor func check() {
        guard !puzzle.state.won else { return }
        var spent = false
        app.update { spent = $0.useCheck() }
        if !spent { outKind = .check; outOf = true; return }
        puzzle.check()
        app.sfx(puzzle.state.bad.isEmpty ? .good : .no)
    }

    /// Magic Keyboard: move the selection along the phrase (left/right or up/down step to the next or previous symbol).
    @MainActor func step(_ d: Int) {
        let order = puzzle.m.cells.map(\.c).reduce(into: [Character]()) { if !$0.contains($1) { $0.append($1) } }
        guard !order.isEmpty else { return }
        let i = order.firstIndex(of: puzzle.state.sel) ?? (d > 0 ? -1 : 0)
        puzzle.select(order[((i + d) % order.count + order.count) % order.count])
    }
}

struct SecretScreen: View {
    @Environment(AppModel.self) private var app
    @State private var model: SecretModel?
    let index: Int
    init(app: AppModel, index: Int) { self.index = index; _model = State(initialValue: SecretModel(app: app, index: index)) }
    /// Today's Secret Messages daily.
    init(daily app: AppModel) {
        index = -1
        let plan = MessageDailyPlan(day: DayClock.dayNumber(), profile: app.profile)
        _model = State(initialValue: plan.flatMap { SecretModel(app: app, daily: $0) })
    }

    var body: some View {
        ZStack {
            GeometryReader { g in MapKnit(screen: g.size, world: model?.puzzle.m.world ?? 0) }.ignoresSafeArea()
            if let model { SecretBody(model: model).environment(\.feltWorld, model.puzzle.m.world) }
            else { StitchedCard { VStack(spacing: 12) { Text(S.locked).font(.title2.bold()); Button(S.back) { app.back() }.buttonStyle(.borderedProminent) }.foregroundStyle(Theme.ink) } }
        }
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }
}

/// A secret message on Kelly's felt page: the same header, board, keys and tools as a level, with brown squares and a felt symbol
/// under each one, and no bonus tray. On a wide screen the keys and tools stand to the right of the board.
struct SecretBody: View {
    @Environment(AppModel.self) private var app
    @State private var size = CGSize(width: 390, height: 800)
    @FocusState private var typing: Bool
    @Environment(\.accessibilityReduceMotion) private var still
    let model: SecretModel

    private var wide: Bool { size.width > size.height * 1.1 }
    private var big: Bool { min(size.width, size.height) > 600 }
    private var rightWidth: CGFloat { big ? min(560, size.width * 0.38) : min(400, size.width * 0.48) }
    private var world: Int { model.puzzle.m.world }
    /// The tutorial still to show: the first two pages, then one page per world with something different.
    private var guide: Int? {
        if !app.profile.hasSeen(Seen.envelopeIntro) { return 0 }
        return world > 0 && !S.messageTip(world).isEmpty && !app.profile.hasSeen(Seen.message(world)) ? world : nil
    }

    var body: some View {
        let won = model.finished                       // the keys stay until the last word has danced
        VStack(spacing: big ? 14 : 8) {
            topBar
            if wide {
                HStack(spacing: 18) {
                    board.frame(maxWidth: .infinity)
                    ViewThatFits(in: .vertical) {
                        rightColumn
                        ScrollView(.vertical, showsIndicators: false) { rightColumn }
                    }
                    .frame(width: rightWidth).frame(maxHeight: .infinity)
                }
            } else {
                title
                board
                message
                if !won { SecretKeys(model: model, height: big ? 64 : 44, gap: big ? 16 : 10); tools }
            }
        }
        .frame(maxWidth: big && !wide ? 720 : .infinity)
        .padding(.horizontal, 8).padding(.vertical, 6)
        .background(GeometryReader { g in Color.clear.onAppear { size = g.size }.onChange(of: g.size) { _, s in size = s } })
        .focusable().focused($typing).onAppear { typing = true; model.still = still }
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                if !still && guide == nil { model.idle() }
            }
        }
        .focusEffectDisabled()
        .onKeyPress(phases: .down) { press in keyboard(press) }
        .overlay { if model.finished { win } }
        .overlay {
            if let guide, !won {
                SecretIntro(twist: guide) {
                    app.update { if guide == 0 { $0.markSeen(Seen.envelopeIntro); $0.markSeen(Seen.iconKeyTutorial) } else { $0.markSeen(Seen.message(guide)) } }
                }
                .id(guide)
            }
        }
        .overlay { if model.outOf { OutOfCard(hint: model.outKind == .hint, more: { model.outOf = false; app.go(.store) }, close: { model.outOf = false }) } }
    }

    var topBar: some View {
        let daily = model.daily != nil
        return HStack(spacing: big ? 16 : 8) {
            RedHomeButton(size: big ? 72 : 48) { app.home() }.buttonStyle(SquashStyle()).accessibilityLabel(S.back)
            if !wide { Spacer(minLength: 0) }
            LevelHeaderCard(title: daily ? S.daily : Content.shared.worlds[world].name, sub: daily ? "" : S.message(model.index % 10 + 1),
                            stars: min(3, max(1, 3 - model.puzzle.state.used)), big: big).frame(width: big ? 290 : 168, height: big ? 90 : 54)
            if wide { title.frame(maxWidth: .infinity) } else { Spacer(minLength: 0) }
            BalanceCard(count: app.profile.buttons, big: big).frame(width: big ? 150 : 86, height: big ? 72 : 44)
        }
    }

    var title: some View {
        Text(model.puzzle.m.message.title).font(.system(size: big ? 64 : 40, weight: .black, design: .rounded)).foregroundStyle(Theme.cream)
            .shadow(color: Color(red: 0.05, green: 0.25, blue: 0.3).opacity(0.7), radius: 0, x: 0, y: big ? 4 : 2.5)
            .feltShadow(big ? 0.8 : 0.5, strength: 0.6).lineLimit(1).minimumScaleFactor(0.5).accessibilityAddTraits(.isHeader)
    }

    var message: some View {
        Text(model.puzzle.state.message ?? " ").font(.system(.subheadline, design: .rounded, weight: .semibold)).foregroundStyle(Theme.cream).frame(height: 20)
    }

    var rightColumn: some View {
        VStack(spacing: big ? 34 : 8) {
            message
            if !model.finished { SecretKeys(model: model, height: big ? 64 : 36, gap: big ? 28 : 10); tools }
        }
    }

    var tools: some View {
        let w: CGFloat = big ? (wide ? 128 : 170) : (wide ? 84 : min(104, (size.width - 40) / 3 / 1.08))
        return HStack(spacing: big ? 16 : 8) {
            ToolCard(title: S.hint, icon: "p-i-bulb", symbol: "lightbulb.fill", badge: app.profile.hints, width: w) { model.hint() }
            ToolCard(title: S.undo, icon: "p-i-undo", symbol: "arrow.uturn.backward", badge: nil, width: w) { model.undo() }
            ToolCard(title: S.check, icon: "p-i-check", symbol: "checkmark", badge: app.profile.checks, width: w) { model.check() }
        }
    }

    /// Squares as large as the cream card allows, with the lines spread over it.
    var board: some View {
        let p = model.puzzle, m = p.m, on = p.state.won ? Set(m.cells.map(\.c)) : p.locked(), shut = p.state.won ? [] : p.shut(), xs = m.places(solved: on)
        let solved: [Bool] = m.words.map { $0.allSatisfy(on.contains) }, first: [Int] = Self.places(m)
        return ZStack {
            NineSlice(name: Felt.art("p-board", world), cap: 60, scale: big ? 2.4 : 3.2).feltShadow(big ? 1.6 : 1)
            GeometryReader { g in
                let n = CGFloat(m.message.rows.count), w = g.size.width, h = g.size.height
                let most: CGFloat = big ? 92 : 56, across: CGFloat = w * 0.91 / (CGFloat(max(m.wide, 7)) * 1.05), down: CGFloat = h * 0.9 / (n * 2)
                let t: CGFloat = min(most, across, down), room: CGFloat = h * 0.89 - t * 1.78
                let pitch: CGFloat = n > 1 ? min(t * 3.4, room / (n - 1)) : 0
                ForEach(m.cells.indices, id: \.self) { k in
                    let cell = m.cells[k], x: CGFloat = w / 2 + CGFloat(xs[k]) * t * 1.05, y: CGFloat = h / 2 + (CGFloat(cell.row) - (n - 1) / 2) * pitch
                    SecretSquare(model: model, k: k, size: t, hidden: shut.contains(k), set: on.contains(cell.c), done: solved[cell.word], place: first[k])
                        .position(x: x, y: y)
                }
            }
        }
        .frame(maxHeight: .infinity)
    }

    /// Each square's place in its own word.
    private static func places(_ m: SecretMessage) -> [Int] {
        var out: [Int] = [], word = -1, n = 0
        for c in m.cells { if c.word != word { word = c.word; n = 0 }; out.append(n); n += 1 }
        return out
    }

    /// Magic Keyboard: letters type, Delete erases, arrows step between icons, Cmd-Z undoes.
    func keyboard(_ press: KeyPress) -> KeyPress.Result {
        guard !model.puzzle.state.won, guide == nil else { return .ignored }
        switch press.key {
        case .delete, .deleteForward: model.erase(); return .handled
        case .leftArrow, .upArrow: model.step(-1); return .handled
        case .rightArrow, .downArrow: model.step(1); return .handled
        default: break
        }
        if press.modifiers.contains(.command) { if press.characters == "z" { model.undo(); return .handled }; return .ignored }
        if let ch = press.characters.uppercased().first, ch.isLetter, ch.isASCII { model.type(ch); return .handled }
        return .ignored
    }

    /// The card after a finished message: the sentence, its stars and what it paid. The message hangs itself up at home.
    var win: some View { SecretWin(model: model) { app.back() } }
}

struct SecretWin: View {
    let model: SecretModel
    var settled = false
    let done: () -> Void
    var body: some View {
        FinishedCard(title: model.puzzle.m.message.display.joined(separator: " "), go: model.dailyAward != nil ? S.goalDone : S.next, settled: settled, action: done) { k in
            if let d = model.dailyAward { Earnings(buttons: d.buttons, note: S.streak(d.streak), k: k) }
            else {
                HStack(spacing: 20 * k) { ForEach(0..<4, id: \.self) { i in StarPic(on: i < (model.award?.stars ?? model.puzzle.shone), size: 130 * k) } }
                    .padding(.top, 20 * k).accessibilityElement(children: .ignore).accessibilityLabel(S.starsOf(model.award?.stars ?? model.puzzle.shone))
                if let a = model.award { Earnings(buttons: a.buttons, note: "", k: k) }
            }
        }
    }
}

/// One square of a message with its felt symbol underneath. Brown while it is open, cream once its letter is settled, coral with its word.
struct SecretSquare: View {
    let model: SecretModel
    let k: Int
    let size: CGFloat
    let hidden: Bool, set: Bool, done: Bool
    let place: Int                                                     // its place in the word: a finished word hops letter by letter
    @Environment(\.accessibilityReduceMotion) private var still

    var body: some View {
        let p = model.puzzle, m = p.m, c = m.cells[k].c, worn = m.worn[c] != nil && !set
        let value: Character? = p.state.won ? m.real(c) : hidden ? nil : p.value(c)
        let sel = !p.state.won && !hidden && !set && c == p.state.sel, bad = p.state.bad.contains(c)
        Button { press(c, bad: bad) } label: { face(value, sel: sel, bad: bad, worn: worn).contentShape(Rectangle()) }
        .buttonStyle(SquashStyle(quiet: false))
        .sensoryFeedback(.impact(flexibility: .soft), trigger: value)
        .sensoryFeedback(.error, trigger: bad) { _, now in now }
        .animation(still ? nil : .easeInOut(duration: 0.4), value: p.state.won)
        .accessibilityLabel(spoken(value, worn: worn))
    }

    private func spoken(_ value: Character?, worn: Bool) -> String {
        let m = model.puzzle.m, c = m.cells[k].c
        var name = m.icon(c) ?? "symbol"
        if worn { name = "worn symbol" }
        if hidden { name = "covered" }
        var letter = "empty"
        if let value { letter = String(value) }
        return "\(name), \(letter)\(set ? ", set" : "")"
    }

    private func press(_ c: Character, bad: Bool) {
        if hidden { return }
        let won = model.puzzle.state.won
        model.select(set ? model.puzzle.m.real(c) : c)
        if bad && !won { model.erase() }                               // the red x rubs its letter out
    }

    private func face(_ value: Character?, sel: Bool, bad: Bool, worn: Bool) -> some View {
        let m = model.puzzle.m, z = size * 0.72, wrong = bad && !still
        return VStack(spacing: size * 0.12) {
            GiggleBurst(since: model.giggling == k ? model.giggledAt : nil) { moving(value, sel: sel, bad: bad, mirrored: m.world == 4) }
                .modifier(Shake(t: wrong ? 1 : 0)).animation(wrong ? .linear(duration: 0.35) : nil, value: bad)
            symbol(m, m.cells[k].c, worn: worn).frame(width: z, height: z).scaleEffect(sel ? 1.16 : 1).opacity(hidden ? 0 : 1)
        }
    }

    /// The square as it moves, drawn afresh every frame only while something moves: the same landing and dances as a level's tiles.
    private func moving(_ value: Character?, sel: Bool, bad: Bool, mirrored: Bool) -> some View {
        TimelineView(.animation(minimumInterval: nil, paused: !model.busy)) { tl in
            let now: Date = model.busy ? tl.date : .distantFuture
            tile(value, sel: sel, bad: bad, mirrored: mirrored, now: now).posed(model.dancing(k, place: place, now), size)
        }
    }

    /// Brown until its letter is settled, then cream; a finished word turns coral square by square along its dance.
    private func coat(_ now: Date) -> String {
        if done, now >= (model.words[model.puzzle.m.cells[k].word] ?? .distantPast).addingTimeInterval(Double(place) * Choreography.beat + 0.12) { return "p-t-coral" }
        if done, let c = given { return c }
        return set ? (done ? "p-t-brown" : "p-t-cream") : "p-t-brown"
    }
    /// A given letter was cream before its word was finished.
    private var given: String? { let p = model.puzzle, c = p.m.cells[k].c; return p.m.given.contains(c) || p.state.fixed.contains(c) ? "p-t-cream" : nil }

    private func felt(_ art: String, _ h: CGFloat) -> some View {
        let plain: Color = art == "p-t-coral" ? Theme.stitch : art == "p-t-cream" ? Theme.cream : Ink.brown
        return Pic(art, stretch: true) { RoundedRectangle(cornerRadius: size * 0.2).fill(plain) }.frame(width: size, height: h).feltShadow(size / 60)
    }

    private func tile(_ value: Character?, sel: Bool, bad: Bool, mirrored: Bool, now: Date) -> some View {
        let h = size * 0.94, coat = self.coat(now), lid = model.puzzle.m.world == 3 ? "p-t-soil" : "tile-wrapped"
        let landAt: Date = model.lands[k] ?? .distantPast
        let land: TilePose = model.lands[k].map { TilePose.landing(now.timeIntervalSince($0)) } ?? .rest
        let lifting: Double = model.opens[k].map { min(1, max(0, now.timeIntervalSince($0) / 0.5)) } ?? 1
        return ZStack {
            if hidden { felt(lid, h) } else {
                if value == nil || now < landAt.addingTimeInterval(0.13) { felt("p-t-brown", h) }          // the empty square, until the letter lands
                if sel { ring(h) }
                if let value {
                    ZStack { felt(coat, h); letter(value, mirrored: mirrored, cream: coat == "p-t-cream") }.posed(land, size)
                }
                if lifting < 1 { felt(lid, h).scaleEffect(1 + 0.18 * lifting).opacity(1 - lifting) }        // the wrapping or the soil comes off
            }
            if bad { cross.offset(x: -size * 0.4, y: -h * 0.4) }
        }
        .frame(width: size, height: h)
    }

    private func ring(_ h: CGFloat) -> some View {
        let w = size * 1.06, r = size * 0.2
        return ZStack {
            RoundedRectangle(cornerRadius: r).stroke(Ink.orange, lineWidth: max(3, size * 0.07))
            RoundedRectangle(cornerRadius: r).inset(by: size * 0.05).stroke(Color.white.opacity(0.9), lineWidth: 1.5)
        }
        .frame(width: w, height: h * 1.08)
    }

    private func letter(_ value: Character, mirrored: Bool, cream: Bool) -> some View {
        Text(String(value)).font(.system(size: size * 0.56, weight: .heavy, design: .rounded)).foregroundStyle(cream ? Ink.brown : Theme.cream)
            .shadow(color: .black.opacity(cream ? 0 : 0.45), radius: 1, y: 1).scaleEffect(x: mirrored ? -1 : 1)
    }

    private var cross: some View {
        let z = size * 0.46
        return ZStack {
            Circle().fill(Color(red: 0.77, green: 0.15, blue: 0.1))
            Circle().stroke(Theme.cream, lineWidth: max(1.5, size * 0.035))
            Image(systemName: "xmark").font(.system(size: size * 0.22, weight: .heavy)).foregroundStyle(.white)
        }
        .frame(width: z, height: z)
    }

    @ViewBuilder private func symbol(_ m: SecretMessage, _ c: Character, worn: Bool) -> some View {
        if worn { wornPatch }
        else { Pic("p-sy-" + (m.icon(c) ?? "star")).feltShadow(size / 130) }
    }

    private var wornPatch: some View {
        let edge = StrokeStyle(lineWidth: size * 0.045, dash: [size * 0.09, size * 0.07])
        return ZStack {
            Circle().fill(Color(red: 0.91, green: 0.78, blue: 0.6))
            Circle().strokeBorder(Color(red: 0.73, green: 0.54, blue: 0.36), style: edge)
            Text("?").font(.system(size: size * 0.42, weight: .heavy, design: .rounded)).foregroundStyle(Color(red: 0.54, green: 0.35, blue: 0.2))
        }
    }
}

/// The keys of a secret message: a letter that is settled turns teal, and every letter in use wears its symbol on its corner.
struct SecretKeys: View {
    let model: SecretModel
    var height: CGFloat = 44
    var gap: CGFloat = 10
    private let rows = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]
    var body: some View {
        let p = model.puzzle, on = p.locked()
        GeometryReader { g in
            let w = (g.size.width - 9 * 5) / 10
            VStack(spacing: gap) {
                ForEach(rows, id: \.self) { row in
                    HStack(spacing: 5) {
                        ForEach(Array(row), id: \.self) { ch in
                            let sym = p.state.val.first { $0.value == ch && p.m.worn[$0.key] == nil }?.key
                            key(ch, sym, off: sym.map(on.contains) == true && p.m.worn[p.state.sel] == nil).frame(width: w, height: height)
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .frame(height: height * 3 + gap * 2).padding(.top, height * 0.12)
    }

    private func key(_ ch: Character, _ sym: Character?, off: Bool) -> some View {
        Button { model.type(ch) } label: {
            Text(String(ch)).font(.system(size: height * 0.5, weight: .heavy, design: .rounded)).frame(maxWidth: .infinity, maxHeight: .infinity)
                .background { cap(off) }
                .foregroundStyle(off ? Theme.cream.opacity(0.5) : Theme.ink)
                .overlay(alignment: .topTrailing) { if let sym { badge(sym) } }
        }
        .buttonStyle(SquashStyle(quiet: false))
        .accessibilityLabel(spoken(ch, sym))
    }

    private func cap(_ off: Bool) -> some View {
        let plain: Color = off ? Theme.deepTeal : Theme.cream
        return Pic(off ? "key-used" : "key-normal", stretch: true) { RoundedRectangle(cornerRadius: 9).fill(plain) }.feltShadow(0.5, strength: 0.8)
    }

    /// The symbol this letter is used for, on the key's corner.
    private func badge(_ sym: Character) -> some View {
        let z = height * 0.58
        return Pic("p-sk-" + (model.puzzle.m.icon(sym) ?? "star"))
            .frame(width: z, height: z).feltShadow(0.35).offset(x: height * 0.2, y: -height * 0.28)
    }

    private func spoken(_ ch: Character, _ sym: Character?) -> String {
        guard let sym else { return String(ch) }
        return "\(ch), used for \(model.puzzle.m.icon(sym) ?? "a symbol")"
    }
}
#endif
