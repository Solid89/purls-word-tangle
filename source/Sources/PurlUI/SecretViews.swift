#if canImport(SwiftUI)
import SwiftUI
import Observation
import PurlCore

/// Stand-in icons until the real art arrives (the asset catalog name is `key-<name>`; the code falls back to these).
enum KeyIcon {
    static let symbols: [String: String] = [
        "flower": "camera.macro", "button": "circle.circle.fill", "bell": "bell.fill", "fish": "fish.fill", "cloud": "cloud.fill",
        "sun": "sun.max.fill", "key": "key.fill", "mushroom": "umbrella.fill", "bird": "bird.fill", "spool": "scribble.variable",
        "diamond": "diamond.fill", "house": "house.fill", "leaf": "leaf.fill", "drop": "drop.fill", "clover": "suit.club.fill",
        "flake": "snowflake", "heart": "heart.fill", "moon": "moon.fill", "cherry": "seal.fill",
    ]
    static func system(_ name: String) -> String { symbols[name] ?? "questionmark.circle.fill" }
}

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
    @MainActor private func finishSound(_ wasWon: Bool) {
        guard puzzle.state.won, !wasWon else { return }
        app.sfx(.win)
        if (award?.stars ?? 0) >= 3 { app.sfx(.rosette) }
    }

    @MainActor func type(_ ch: Character) {
        let was = puzzle.state.won, before = puzzle.state.val
        puzzle.put(ch); settle()
        if puzzle.state.val != before { app.sfx(.put, index: run); run += 1 }
        finishSound(was)
    }
    @MainActor func select(_ c: Character) { puzzle.select(c); app.sfx(.tap) }
    @MainActor func erase() { puzzle.erase(); app.sfx(.undo); run = 0 }
    @MainActor func undo() { puzzle.undo(); app.sfx(.undo); run = 0 }
    @MainActor func hint() {
        guard !puzzle.state.won else { return }
        var spent = false
        let was = puzzle.state.won
        app.update { spent = $0.useHint() }
        if !spent { outKind = .hint; outOf = true; return }
        puzzle.hint(); settle(); app.sfx(.hint); finishSound(was)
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

/// The back of the quilt: ten embroidery hoops per world. Locked ones stay visible, with the reason.
struct MessagesView: View {
    @Environment(AppModel.self) private var app
    private let content = Content.shared
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)

    var body: some View {
        ZStack {
            Theme.deepTeal.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if !app.profile.isQuiltTurned {
                        StitchedCard { Text(S.quiltClosed).font(.system(.headline, design: .rounded)).foregroundStyle(Theme.ink) }
                    }
                    ForEach(content.worlds, id: \.index) { w in
                        Text(w.name).font(.system(.title3, design: .rounded, weight: .heavy)).foregroundStyle(Theme.cream)
                        LazyVGrid(columns: columns, spacing: 12) { ForEach(shown(w.index), id: \.self) { hoop($0) } }
                    }
                }
                .padding(16)
            }
        }
        .purlScreen(S.secretTitle)
    }

    /// A world's four story messages, and any other one the player read before the story was shortened.
    func shown(_ w: Int) -> [Int] { (w * 10..<(w * 10 + 10)).filter { Profile.story(world: w).contains($0) || app.profile.messages[$0] > 0 } }

    func hoop(_ i: Int) -> some View {
        let can = app.profile.canRead(message: i), read = app.profile.messages[i] > 0
        let place = (shown(i / 10).firstIndex(of: i) ?? 0) + 1
        return Button { if can { app.go(.secret(i)) } } label: {
            ZStack {
                Circle().fill(can ? Theme.cream : Theme.teal)
                Circle().inset(by: 5).stroke(Theme.stitch.opacity(0.8), style: StrokeStyle(lineWidth: 2, dash: [5, 4]))
                VStack(spacing: 2) {
                    Image(systemName: read ? "checkmark.seal.fill" : (can ? "envelope.fill" : "lock.fill")).font(.title2)
                    Text("\(place)").font(.system(.headline, design: .rounded, weight: .heavy))
                }
                .foregroundStyle(can ? Theme.ink : Theme.cream)
            }
            .aspectRatio(1, contentMode: .fit)
        }
        .buttonStyle(SquashStyle()).disabled(!can)
        .accessibilityLabel("Message \(place), " + (read ? "read, \(S.starsOf(app.profile.messages[i]))" : (can ? "to read" : S.locked)))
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
            Theme.deepTeal.ignoresSafeArea()
            if let model { SecretBody(model: model) }
            else { StitchedCard { VStack(spacing: 12) { Text(S.locked).font(.title2.bold()); Button(S.back) { app.back() }.buttonStyle(.borderedProminent) }.foregroundStyle(Theme.ink) } }
        }
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }
}

struct SecretBody: View {
    @Environment(AppModel.self) private var app
    @Environment(\.accessibilityReduceMotion) private var still
    @State private var size = CGSize(width: 390, height: 800)
    @FocusState private var typing: Bool
    let model: SecretModel

    private var wide: Bool { size.width > 700 && size.width > size.height * 1.1 }

    var body: some View {
        let p = model.puzzle
        VStack(spacing: 8) {
            HStack {
                RedHomeButton { app.home() }
                    .buttonStyle(SquashStyle()).accessibilityLabel(S.back)
                Text(p.m.message.title).font(.system(.title3, design: .rounded, weight: .heavy)).frame(maxWidth: .infinity)
                ButtonsBalance(count: app.profile.buttons)
                PauseMenu()
            }
            .foregroundStyle(Theme.cream)
            if wide {
                HStack(alignment: .top, spacing: 18) {
                    ScrollView { phrase(p).padding(.vertical, 8) }.frame(maxWidth: .infinity)
                    VStack(spacing: 12) { hintLine(p); if !p.state.won { SecretKeyboard(model: model); actions } }.frame(maxWidth: 560)
                }
            } else {
                ScrollView { phrase(p).padding(.vertical, 8) }
                hintLine(p)
                if !p.state.won { SecretKeyboard(model: model); actions }
            }
        }
        .frame(maxWidth: size.width > 700 && !wide ? 720 : .infinity)
        .padding(.horizontal, 8).padding(.vertical, 6)
        .background(GeometryReader { g in Color.clear.onAppear { size = g.size }.onChange(of: g.size) { _, s in size = s } })
        .focusable().focused($typing).onAppear { typing = true }
        .focusEffectDisabled()
        .onKeyPress(phases: .down) { press in keyboard(press) }
        .overlay { if p.state.won { if model.daily == nil { HangItUp(model: model) { app.back() } } else { win } } }
        .overlay { if !app.profile.hasSeen(Seen.envelopeIntro) && !p.state.won { SecretIntro { app.update { $0.markSeen(Seen.envelopeIntro); $0.markSeen(Seen.iconKeyTutorial) } } } }
        .alert(model.outKind == .hint ? S.outOfHints : S.outOfChecks, isPresented: Binding(get: { model.outOf }, set: { model.outOf = $0 })) { Button(S.getMore) { app.go(.store) }; Button(S.ok, role: .cancel) {} } message: { Text(S.outBody) }
    }

    func hintLine(_ p: SecretPuzzle) -> some View {
        Text(p.state.message ?? S.msgTap).font(.system(.footnote, design: .rounded, weight: .semibold)).foregroundStyle(Theme.cream).multilineTextAlignment(.center).frame(minHeight: 34)
    }

    /// Magic Keyboard: letters type, Delete erases, arrows step between icons, Cmd-Z undoes.
    func keyboard(_ press: KeyPress) -> KeyPress.Result {
        guard !model.puzzle.state.won else { return .ignored }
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

    /// Cell numbers grouped into rows, then words, so words stay together when the phrase wraps.
    func wordRows(_ p: SecretPuzzle) -> [[[Int]]] {
        var out: [[[Int]]] = Array(repeating: [], count: p.m.message.rows.count)
        for (k, c) in p.m.cells.enumerated() {
            if let last = out[c.row].last, let prev = last.last, p.m.cells[prev].word == c.word {
                out[c.row][out[c.row].count - 1].append(k)
            } else { out[c.row].append([k]) }
        }
        return out
    }

    func phrase(_ p: SecretPuzzle) -> some View {
        let shut = p.shut(), on = p.locked(), rows = wordRows(p)
        return VStack(spacing: 14) {
            ForEach(0..<rows.count, id: \.self) { r in
                HStack(alignment: .top, spacing: 14) {
                    ForEach(0..<rows[r].count, id: \.self) { w in
                        wordView(rows[r][w], p: p, shut: shut, on: on)
                    }
                }
            }
        }
    }

    func wordView(_ ks: [Int], p: SecretPuzzle, shut: Set<Int>, on: Set<Character>) -> some View {
        HStack(spacing: 3) {
            ForEach(ks, id: \.self) { k in
                square(p.m.cells[k].c, shut: shut.contains(k), on: on, p: p)
            }
        }
    }

    func square(_ c: Character, shut: Bool, on: Set<Character>, p: SecretPuzzle) -> some View {
        let sel = p.state.sel == c && !p.state.won && !shut
        let bad = p.state.bad.contains(c), done = on.contains(c)
        let val = p.value(c)
        return Button { model.select(c) } label: {
            VStack(spacing: 2) {
                Image(systemName: shut ? "gift.fill" : KeyIcon.system(p.m.icon(c) ?? "")).font(.system(size: 17, weight: .bold)).foregroundStyle(Theme.cream)
                ZStack {
                    RoundedRectangle(cornerRadius: 6).fill(done ? Theme.gold.opacity(0.9) : Theme.cream)
                    if sel { RoundedRectangle(cornerRadius: 6).stroke(Theme.stitch, lineWidth: 3) }
                    if let val, !shut {
                        Text(String(val)).font(.system(size: 20, weight: .heavy, design: .rounded)).foregroundStyle(bad ? Theme.stitch : Theme.ink)
                            .id(val).transition(still ? .identity : .scale(scale: 0.3).combined(with: .opacity))
                    }
                    if bad { Image(systemName: "xmark").font(.system(size: 9, weight: .bold)).foregroundStyle(Theme.stitch).offset(x: 9, y: -10) }
                    if done { Image(systemName: "lock.fill").font(.system(size: 7)).foregroundStyle(Theme.ink.opacity(0.55)).offset(x: 9, y: 11) }
                }
                .frame(width: 26, height: 30)
                .animation(still ? nil : .spring(response: 0.28, dampingFraction: 0.5), value: val)
            }
        }
        .modifier(Shake(t: bad && !still ? 1 : 0))
        .animation(bad && !still ? .linear(duration: 0.35) : nil, value: bad)
        .sensoryFeedback(.impact(flexibility: .soft), trigger: val)
        .sensoryFeedback(.error, trigger: bad) { _, now in now }
        .buttonStyle(SquashStyle(quiet: false))
        .accessibilityLabel("\(p.m.icon(c) ?? "symbol"), " + (shut ? "wrapped" : (val.map { String($0) } ?? "empty")) + (done ? ", set" : ""))
    }

    var actions: some View {
        HStack(spacing: 10) {
            ActionButton(title: S.hint, symbol: "lightbulb.fill", badge: app.profile.hints) { model.hint() }
            ActionButton(title: S.check, symbol: "checkmark.circle.fill", badge: app.profile.checks) { model.check() }
            ActionButton(title: S.undo, symbol: "arrow.uturn.backward", badge: nil) { model.undo() }
            ActionButton(title: S.erase, symbol: "delete.left.fill", badge: nil) { model.erase() }
        }
    }

    var win: some View {
        ZStack {
            Color.black.opacity(0.45).ignoresSafeArea()
            StitchedCard(radius: 28) {
                VStack(spacing: 14) {
                    Text(S.msgDone).font(.system(.title, design: .rounded, weight: .heavy))
                    Text(model.puzzle.m.message.display.joined(separator: " ")).font(.system(.title3, design: .serif)).multilineTextAlignment(.center)
                    if let d = model.dailyAward { Text(S.dailyEarned(d.buttons, d.streak)).font(.system(.title3, design: .rounded, weight: .bold)) }
                    else { HStack(spacing: 6) { ForEach(0..<4, id: \.self) { i in StarPic(on: i < (model.award?.stars ?? model.puzzle.shone), size: 34) } }
                        .accessibilityLabel(S.starsOf(model.award?.stars ?? model.puzzle.shone)) }
                    if let a = model.award { Text(S.earned(a.buttons)).font(.system(.title3, design: .rounded, weight: .bold)) }
                    Button(S.toPath) { app.back() }.buttonStyle(.borderedProminent)
                }
                .foregroundStyle(Theme.ink)
            }
            .padding(32)
        }
    }
}

struct SecretKeyboard: View {
    let model: SecretModel
    private let rows = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]
    var body: some View {
        let on = model.puzzle.locked()
        VStack(spacing: 6) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 4) {
                    ForEach(Array(row), id: \.self) { ch in
                        let off = on.contains(ch) && model.puzzle.m.worn.isEmpty
                        Button { model.type(ch) } label: {
                            Text(String(ch)).font(.system(.title3, design: .rounded, weight: .heavy)).frame(maxWidth: .infinity, minHeight: 42)
                                .background(RoundedRectangle(cornerRadius: 9).fill(off ? Theme.teal : Theme.cream))
                                .foregroundStyle(off ? Theme.cream.opacity(0.45) : Theme.ink)
                        }
                          .buttonStyle(SquashStyle(quiet: false)).accessibilityLabel(String(ch) + (off ? ", already placed" : ""))
                    }
                    if row == rows.last {
                        Button { model.erase() } label: {
                            Image(systemName: "delete.left.fill").font(.system(.title3, weight: .bold)).frame(maxWidth: .infinity, minHeight: 42)
                                .background(RoundedRectangle(cornerRadius: 9).fill(Theme.gold)).foregroundStyle(Theme.ink)
                        }
                        .buttonStyle(SquashStyle(quiet: false)).accessibilityLabel(S.erase)
                    }
                }
            }
        }
    }
}
#endif
