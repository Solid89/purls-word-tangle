#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// Where each tile sits. One place for the maths, so the yarn and the tiles always line up.
struct BoardLayout {
    let width: CGFloat
    let rows: [Int]               // letters per row, bonus row last
    var cap: CGFloat = 52          // bigger squares on iPad
    var bonusRow = true            // false when the bonus word sits in its own tray under the board
    var tile: CGFloat { min(cap, (width - 8) / CGFloat(max(rows.max() ?? 5, 4)) - 6) }
    var gap: CGFloat { 6 }
    var height0: CGFloat = 0       // the room there is, top to bottom (0 = not known): rows spread out to use it
    var rowGap: CGFloat {          // room for the rope between rows
        let least = max(16, tile * 0.55)
        guard height0 > 0, rows.count > 1 else { return least }
        let spare = (height0 - (CGFloat(rows.count) + 1.2) * tile) / CGFloat(rows.count - 1)
        return min(max(least, spare), tile * 1.65)
    }
    var bonusGap: CGFloat { 22 }
    func y(_ w: Int) -> CGFloat { tile / 2 + CGFloat(w) * (tile + rowGap) + (bonusRow && w == rows.count - 1 ? bonusGap : 0) }
    func x(_ w: Int, _ i: Int) -> CGFloat {
        let n = CGFloat(rows[w]); let total = n * tile + (n - 1) * gap
        return (width - total) / 2 + tile / 2 + CGFloat(i) * (tile + gap)
    }
    var height: CGFloat { y(rows.count - 1) + tile / 2 }
}

/// Yarn colours.
enum Yarn {
    /// Same order as `RopeArt.names`: red, teal, purple, gold, pink, green, blue, orange.
    static let colours: [Color] = [
        Color(red: 0.90, green: 0.27, blue: 0.27), Color(red: 0.16, green: 0.62, blue: 0.60), Color(red: 0.60, green: 0.36, blue: 0.77),
        Color(red: 0.95, green: 0.70, blue: 0.12), Color(red: 0.93, green: 0.42, blue: 0.62), Color(red: 0.52, green: 0.65, blue: 0.15),
        Color(red: 0.25, green: 0.45, blue: 0.80), Color(red: 0.95, green: 0.50, blue: 0.10),
    ]
    static func colour(_ hue: Int) -> Color { colours[hue % colours.count] }
}

struct PuzzleScreen: View {
    @Environment(AppModel.self) private var app
    let world: Int, level: Int
    @State private var play: PlayModel?

    /// The session is made once, here, so it keeps its state while the screen redraws.
    init(app: AppModel, world: Int, level: Int) {
        self.world = world; self.level = level
        _play = State(initialValue: PlayModel(app: app, world: world, level: level))
    }

    /// A level of the running seasonal event.
    init(event app: AppModel, level i: Int) {
        world = 0; level = -2
        _play = State(initialValue: Events.current().flatMap { PlayModel(app: app, event: $0, level: i) })
    }

    /// Today's daily puzzle.
    init(daily app: AppModel) {
        world = 0; level = -1
        _play = State(initialValue: PlayModel(app: app, daily: DailyPlan(day: DayClock.dayNumber(), profile: app.profile)))
    }

    var body: some View {
        ZStack {
            GeometryReader { g in MapKnit(screen: g.size, world: play?.session.world ?? world) }.ignoresSafeArea()
            if let play {
                PuzzleBody(play: play, world: world, level: level).environment(\.feltWorld, play.session.world)
            } else {
                // a locked or unknown level never leaves a dead end
                StitchedCard { VStack(spacing: 12) { Text(S.locked).font(.title2.bold()); Button(S.back) { app.back() }.buttonStyle(.borderedProminent) }.foregroundStyle(Theme.ink) }
            }
        }
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }
}

struct PuzzleBody: View {
    @Environment(AppModel.self) private var app
    let play: PlayModel
    let world: Int, level: Int
    @State private var size = CGSize(width: 390, height: 800)
    @FocusState private var typing: Bool
    @Environment(\.accessibilityReduceMotion) private var still

    /// Landscape (iPad, and now iPhone too): the board on the left, the keys and buttons on the right (the approved iPad layout).
    private var wide: Bool { size.width > size.height * 1.1 }
    private var big: Bool { min(size.width, size.height) > 600 }          // iPad, not a phone on its side
    private var rightWidth: CGFloat { big ? min(560, size.width * 0.42) : min(400, size.width * 0.48) }
    private var cardPad: CGFloat { big ? 34 : 20 }
    /// The width of the column the board card and the bonus tray share.
    private var columnWidth: CGFloat {
        let full = (big && !wide ? min(size.width, 720) : size.width) - 16
        return wide ? size.width - rightWidth - 18 - 16 : full
    }
    /// One layout for the board and the bonus tray, so their squares are the same size.
    private var layout: BoardLayout {
        BoardLayout(width: columnWidth - 2 * cardPad, rows: play.model.rows.prefix(play.model.n).map(\.count), cap: big ? 84 : (wide ? 40 : 52), bonusRow: false)
    }

    var body: some View {
        let lv = play.model.level
        VStack(spacing: big ? 14 : 8) {
            topBar(lv)
            if wide {
                HStack(alignment: .top, spacing: 18) {
                    VStack(spacing: 10) { boardCard; BonusTray(play: play, layout: layout) }.frame(maxWidth: .infinity)
                    ViewThatFits(in: .vertical) {                          // scrolls only when a short iPhone screen needs it
                        rightColumn
                        ScrollView(.vertical, showsIndicators: false) { rightColumn }
                    }
                    .frame(width: rightWidth).frame(maxHeight: .infinity)
                }
            } else {
                clue(lv)
                boardCard
                BonusTray(play: play, layout: layout)
                message
                if !finished { pairsTray; Keyboard(play: play, keyHeight: big ? 64 : 44); actions }
            }
        }
        .frame(maxWidth: big && !wide ? 720 : .infinity)
        .padding(.horizontal, 8).padding(.vertical, 6)
        .background(GeometryReader { g in Color.clear.onAppear { size = g.size }.onChange(of: g.size) { _, s in size = s } })
        .overlayPreferenceValue(TileSpots.self) { StarFlights(play: play, spots: $0) }
        .focusable().focused($typing).onAppear { typing = true; play.arrive(still: still) }
        .focusEffectDisabled()
        .onKeyPress(phases: .down) { press in keyboard(press) }
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                if !still && !needsTutorial { play.idle() }
            }
        }
        .overlay { if finished { WinCard(play: play, world: world, level: level) } }
        .overlay { if needsTutorial { WorldsTutorial(world: world) { app.update { $0.markSeen(WorldsTutorial.id(world)) } } } }
        .overlay {
            if play.outOf != nil {
                OutOfCard(hint: play.outKind == .hint, more: { play.outOf = nil; app.go(.store) }, close: { play.outOf = nil })
            }
        }
    }

    /// Won, and the last word has danced: now the card may come up.
    var finished: Bool { play.session.isWon && !play.busy }

    var rightColumn: some View {
        VStack(spacing: big ? 34 : 8) { message; if !finished { pairsTray; Keyboard(play: play, keyHeight: big ? 64 : 38); actions } }
    }

    /// The big cream felt card the word rows sit on.
    var boardCard: some View {
        ZStack {
            NineSlice(name: Felt.art("p-board", play.session.world), cap: 60, scale: big ? 2.4 : 3.2).feltShadow(big ? 1.6 : 1)
            boardView.padding(cardPad)
        }
        .frame(maxHeight: .infinity)
    }

    /// The board for the card's real height: the squares shrink to fit it (never under 30 points), then the rows spread to fill it.
    func spread(_ height: CGFloat) -> BoardLayout {
        var l = layout
        let n = CGFloat(l.rows.count)
        l.height0 = height
        l.cap = max(30, min(l.cap, height / (n + 0.9 + 0.6 * (n - 1))))
        return l
    }

    var boardView: some View {
        GeometryReader { geo in
            let layout = spread(geo.size.height)
            let rows = Board(play: play, layout: layout).frame(width: geo.size.width, height: layout.height)
            if layout.height <= geo.size.height {
                rows.frame(height: geo.size.height)               // centred on the card
            } else {
                ScrollView(.vertical, showsIndicators: false) { rows }      // only when the rows are taller than the card
            }
        }
    }

    /// Magic Keyboard: letters type, Delete erases, arrows move between squares, Cmd-Z undoes.
    func keyboard(_ press: KeyPress) -> KeyPress.Result {
        guard !play.session.isWon else { return .ignored }
        switch press.key {
        case .delete, .deleteForward: play.erase(); return .handled
        case .leftArrow: play.move(0, -1); return .handled
        case .rightArrow: play.move(0, 1); return .handled
        case .upArrow: play.move(-1, 0); return .handled
        case .downArrow: play.move(1, 0); return .handled
        default: break
        }
        if press.modifiers.contains(.command) { if press.characters == "z" { play.undo(); return .handled }; return .ignored }
        if let ch = press.characters.uppercased().first, ch.isLetter, ch.isASCII { play.type(ch); return .handled }
        return .ignored
    }

    /// The first world's page shows on the first puzzle of any kind; each other world's page on its first level.
    var needsTutorial: Bool { !play.session.isWon && !app.profile.hasSeen(WorldsTutorial.id(world)) && (world < 1 || level == 0) }

    /// The card's two lines: the world, and the level with its stars (a daily or event level names itself).
    func headerTitles() -> (String, String, Int?) {
        if level >= 0, world >= 0 { return (Content.shared.worlds[world].name, S.level(Profile.number(world: world, level: level)), min(app.profile.rate[world][level], 3)) }
        return (level == -1 ? S.daily : S.eventTitle, "", nil)
    }

    func topBar(_ lv: Level) -> some View {
        let (title, sub, rated) = headerTitles()
        let stars = rated == nil ? nil : min(3, play.session.puzzle.state.stars)      // the stars still to be won: live, a hint costs one
        return HStack(spacing: big ? 16 : 8) {
            RedHomeButton(size: big ? 72 : 48) { app.home() }
                .buttonStyle(SquashStyle()).accessibilityLabel(S.back)
            LevelHeaderCard(title: title, sub: sub, stars: stars, big: big).frame(width: big ? 290 : 168, height: big ? 90 : 54)
            if wide { clue(lv).frame(maxWidth: .infinity) } else { Spacer(minLength: 0) }
            BalanceCard(count: app.profile.buttons, big: big).frame(width: big ? 150 : 86, height: big ? 72 : 44)
        }
    }

    /// The level's clue in big felt letters, with what it means underneath.
    func clue(_ lv: Level) -> some View {
        VStack(spacing: 0) {
            Text(lv.title).font(.system(size: big ? 64 : 40, weight: .black, design: .rounded)).foregroundStyle(Theme.cream)
                .shadow(color: Color(red: 0.05, green: 0.25, blue: 0.3).opacity(0.7), radius: 0, x: 0, y: big ? 4 : 2.5)
                .feltShadow(big ? 0.8 : 0.5, strength: 0.6).lineLimit(1).minimumScaleFactor(0.5)
        }
        .accessibilityElement(children: .combine).accessibilityAddTraits(.isHeader)
    }

    var message: some View {
        Text(play.puzzle.state.message?.text ?? " ")
            .font(.system(.subheadline, design: .rounded, weight: .semibold)).foregroundStyle(Theme.cream)
            .frame(height: 20).accessibilityLabel(play.puzzle.state.message?.text ?? "")
    }

    /// Sugar Cliffs: candies come in pairs that go into two stuck squares.
    @ViewBuilder var pairsTray: some View {
        let sel = play.puzzle.state.sel
        if play.model.mate[sel.w * 10 + sel.i] != nil {
            HStack(spacing: 8) {
                ForEach(Array(play.puzzle.sweets().enumerated()), id: \.offset) { _, s in
                    let used = play.puzzle.lock(s.cell.w, s.cell.i) && play.puzzle.lock(s.cell.w, s.cell.i + 1)
                    Button { play.stick(s.pair) } label: {
                        Text(s.pair).font(.system(.headline, design: .rounded, weight: .heavy)).padding(.horizontal, 12).padding(.vertical, 8)
                            .background(Capsule().fill(used ? Theme.deepTeal : Theme.cream)).foregroundStyle(used ? Theme.cream.opacity(0.5) : Theme.ink)
                    }.buttonStyle(SquashStyle(quiet: false)).disabled(used)
                }
            }
        }
    }

    /// Hint, undo and check, as Kelly's felt cards with a count on the two that run out.
    var actions: some View {
        let w: CGFloat = big ? (wide ? 140 : 170) : (wide ? 84 : min(104, (size.width - 40) / 3 / 1.08))
        return HStack(spacing: big ? 16 : 8) {
            ToolCard(title: S.hint, icon: "p-i-bulb", symbol: "lightbulb.fill", badge: app.profile.hints, width: w) { play.hint() }
            ToolCard(title: S.undo, icon: "p-i-undo", symbol: "arrow.uturn.backward", badge: nil, width: w) { play.undo() }
            ToolCard(title: S.check, icon: "p-i-check", symbol: "checkmark", badge: app.profile.checks, width: w) { play.check() }
        }
    }
}

/// The board: rope behind, tiles on top. The bonus word has its own tray under the board.
struct Board: View {
    let play: PlayModel
    let layout: BoardLayout

    var body: some View {
        ZStack {
            RopeBoard(play: play, layout: layout)
            ForEach(Array(play.model.rows.prefix(play.model.n).enumerated()), id: \.offset) { w, row in
                ForEach(Array(row.enumerated()), id: \.offset) { i, _ in
                    idler(Cell(w, i))
                        .position(x: layout.x(w, i), y: layout.y(w))
                }
            }
        }
    }

    func idler(_ c: Cell) -> some View {
        GiggleBurst(since: play.giggling == c ? play.giggledAt : nil) { TileView(play: play, cell: c, size: layout.tile) }
    }
}

/// A short side-to-side wobble: a wrong square shakes its head once.
struct Shake: GeometryEffect {
    var t: CGFloat
    var animatableData: CGFloat { get { t } set { t = newValue } }
    func effectValue(size: CGSize) -> ProjectionTransform { ProjectionTransform(CGAffineTransform(translationX: 6 * sin(t * .pi * 4), y: 0)) }
}

extension View {
    /// Draws a square where the dance puts it.
    func posed(_ p: TilePose, _ size: CGFloat) -> some View {
        scaleEffect(x: CGFloat(p.sx), y: CGFloat(p.sy)).rotationEffect(.degrees(p.turn)).offset(x: CGFloat(p.x) * size, y: CGFloat(p.y) * size).opacity(p.alpha)
    }
}

struct TileView: View {
    let play: PlayModel
    let cell: Cell
    let size: CGFloat
    @Environment(\.accessibilityReduceMotion) private var still

    /// The red x on a wrong letter.
    private var cross: some View {
        Circle().fill(Color(red: 0.77, green: 0.15, blue: 0.1)).overlay(Circle().stroke(Theme.cream, lineWidth: max(1.5, size * 0.035)))
            .overlay(Image(systemName: "xmark").font(.system(size: size * 0.2, weight: .heavy)).foregroundStyle(.white))
            .frame(width: size * 0.42, height: size * 0.42).shadow(color: .black.opacity(0.4), radius: 1.5, y: 1)
    }

    var body: some View {
        let p = play.puzzle, m = play.model
        let r = m.root(cell.w, cell.i)
        let shut = p.shut(cell.w, cell.i) && !p.state.won
        let cog = m.cog[r]
        let locked = p.lock(cell.w, cell.i)
        let made = locked && (p.state.won || p.ok(cell.w))                                // part of a finished word
        let selected = !p.state.won && p.state.sel == cell && !locked
        let bad = p.state.bad.contains(r)
        let value = shut ? nil : p.value(cell.w, cell.i)
        let seed = cell.w < m.n && cell.w >= p.grown()
        let inBonus = cell.w < m.n && m.rows[m.n].contains(m.rows[cell.w][cell.i])       // this letter is in the bonus word too
        let tileH = size * 0.92
        Button { play.tap(cell) } label: {
            TimelineView(.animation(minimumInterval: nil, paused: !play.busy)) { tl in
                let now: Date = play.busy ? tl.date : .distantFuture
                let land = play.lands[cell].map { TilePose.landing(now.timeIntervalSince($0)) } ?? .rest
                let coat = self.coat(made: made, locked: locked, now: now)
                ZStack {
                    // the empty square is there until the letter lands; then the whole tile is the letter's, so its bounce is never hidden by a still frame
                    if shut || value == nil || now < (play.lands[cell] ?? .distantPast).addingTimeInterval(0.13) { felt(shut ? "tile-wrapped" : frameArt, shut: shut, tileH) }
                    if selected {
                        RoundedRectangle(cornerRadius: size * 0.2).stroke(Ink.orange, lineWidth: max(3, size * 0.07)).frame(width: size * 1.06, height: tileH * 1.1)
                            .overlay(RoundedRectangle(cornerRadius: size * 0.2).inset(by: size * 0.05).stroke(.white.opacity(0.9), lineWidth: 1.5).frame(width: size * 1.06, height: tileH * 1.1))
                            .shadow(color: Ink.orange.opacity(0.55), radius: size * 0.1)
                    }
                    if shut { Image(systemName: seed ? "leaf.fill" : "snowflake").font(.system(size: size * 0.42)).foregroundStyle(Theme.cream) }
                    else if let value {
                        ZStack {                                                          // the letter comes with its whole tile; frame, cream and coral are coats of that one tile
                            felt(coat, shut: false, tileH)
                            Text(String(value)).font(.system(size: size * 0.52, weight: .heavy, design: .rounded))
                                .foregroundStyle(letterColour(locked: coat == "p-t-cream", bad: bad)).shadow(color: .black.opacity(coat == "p-t-cream" ? 0 : 0.35), radius: 0, y: 1)
                        }
                        .posed(land, size)
                    }
                    if inBonus && !shut { Pic("p-star").frame(width: size * 0.3, height: size * 0.3).feltShadow(size / 120).offset(x: size * 0.36, y: -tileH * 0.4) }
                    if cog != nil && !shut { Image(systemName: "gearshape.fill").font(.system(size: size * 0.24)).foregroundStyle(Theme.gold).offset(x: size * 0.28, y: -size * 0.28) }
                    if bad && cog != nil { cross.offset(x: -size * 0.32, y: -size * 0.32) }
                }
                .frame(width: size, height: size)
                .posed(play.dancing(cell, now), size)
            }
            .frame(width: size, height: size)
        }
        .overlay(alignment: .topLeading) {       // tap the x and its wrong letter is gone; the corner round it counts too, for a finger
            if bad && cog == nil && !shut {
                Button { play.rub(cell) } label: { cross.frame(width: size * 0.62, height: size * 0.62).contentShape(Rectangle()) }
                    .buttonStyle(SquashStyle()).offset(x: -size * 0.2, y: -size * 0.2).accessibilityLabel(S.rubOut)
            }
        }
        .anchorPreference(key: TileSpots.self, value: .bounds) { [cell: $0] }
        .buttonStyle(SquashStyle(quiet: false))
        .modifier(Shake(t: bad && !still ? 1 : 0))
        .animation(bad && !still ? .linear(duration: 0.35) : nil, value: bad)
        .sensoryFeedback(.impact(flexibility: .soft), trigger: value)
        .sensoryFeedback(.success, trigger: locked) { _, now in now && cell.i == 0 }     // one buzz per word, not one per square
        .sensoryFeedback(.error, trigger: bad) { _, now in now }
        .accessibilityLabel(label(shut: shut, seed: seed, value: value, locked: locked))
    }

    /// Kelly's tiles: a typed letter sits in its coloured frame, a settled one on cream, a finished word is coral (each square in its turn along the word).
    func coat(made: Bool, locked: Bool, now: Date) -> String {
        if made, now >= (play.words[cell.w] ?? .distantPast).addingTimeInterval(Double(cell.i) * Choreography.beat + 0.12) { return "p-t-coral" }
        if locked, !made || play.words[cell.w] == nil || settledBefore, now >= (play.pales[cell] ?? .distantPast) { return "p-t-cream" }
        return frameArt
    }
    /// A given letter, or one settled by another word, was already cream before its own word was finished.
    private var settledBefore: Bool { play.puzzle.state.fixed.contains(play.model.root(cell.w, cell.i)) || play.pales[cell] != nil }
    var frameArt: String {
        if cell.w >= play.model.n { return "p-t-f0" }                                // the bonus squares are all coral
        let rows = [[6, 3, 0, 1, 2], [1, 3, 2, 6, 0], [0, 3, 1, 2, 6]]               // gold, coral, teal, purple and blue, as in the mockup
        return "p-t-f\(rows[cell.w % 3][cell.i % 5])"
    }
    func felt(_ art: String, shut: Bool, _ tileH: CGFloat) -> some View {
        Pic(art) { RoundedRectangle(cornerRadius: size * 0.22).fill(fill(locked: art == "p-t-cream", shut: shut)) }.frame(width: size, height: tileH).feltShadow(size / 70, strength: 0.8)
    }

    /// Brown ink on cream felt; cream letters in the dark hole of an empty frame.
    func letterColour(locked: Bool, bad: Bool) -> Color {
        if bad { return Color(red: 1, green: 0.62, blue: 0.5) }
        return locked ? Ink.brown : Theme.cream
    }

    func fill(locked: Bool, shut: Bool) -> Color { shut ? Theme.deepTeal : (locked ? Color(red: 0.93, green: 0.84, blue: 0.70) : Theme.cream) }

    func label(shut: Bool, seed: Bool, value: Character?, locked: Bool) -> String {
        let row = cell.w == play.model.n ? S.bonusWord : "Word \(cell.w + 1)"
        let state = shut ? (seed ? "still a seed" : "frozen") : (value.map { String($0) } ?? "empty")
        return "\(row), letter \(cell.i + 1), \(state)" + (locked ? ", set" : "")
    }
}

/// One letter key: Kelly's felt key art, struck through when every square for the letter is solved.
struct KeyCap: View {
    let ch: Character
    let off: Bool, spent: Bool
    var height: CGFloat = 42
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            label
        }
        .buttonStyle(SquashStyle(quiet: false))
        .accessibilityLabel(String(ch) + (spent ? ", all used" : ""))
    }
    private var label: some View {
        Text(String(ch)).font(.system(size: height * 0.5, weight: .heavy, design: .rounded))
            .frame(maxWidth: .infinity, minHeight: height)
            .background(back.feltShadow(0.5, strength: 0.8))
            .foregroundStyle(off ? Theme.cream.opacity(0.8) : Theme.ink)
            .overlay { if spent { Rectangle().fill(Theme.cream.opacity(0.6)).frame(height: 2).rotationEffect(.degrees(-20)) } }
    }
    private var back: some View {
        Pic(off ? "key-used" : "key-normal", stretch: true) { RoundedRectangle(cornerRadius: 9).fill(off ? Theme.deepTeal : Theme.cream) }
    }
}

/// The backspace key: clears the selected square.
struct BackKey: View {
    var height: CGFloat = 42
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Image(systemName: "delete.left.fill").font(.system(.title3, weight: .bold))
                .frame(maxWidth: .infinity, minHeight: height)
                .background(Pic("key-backspace", stretch: true) { RoundedRectangle(cornerRadius: 9).fill(Theme.gold) })
                .foregroundStyle(Theme.ink)
        }
        .buttonStyle(SquashStyle(quiet: false)).accessibilityLabel(S.erase)
    }
}

/// On-screen keyboard. Letters with every square solved are struck through; Moonrock Mile offers only floating rocks.
struct Keyboard: View {
    let play: PlayModel
    var keyHeight: CGFloat = 42
    private let rows = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]

    var body: some View {
        let offered = Set(play.session.keyboardLetters()), spent = play.puzzle.spentLetters()
        VStack(spacing: 6) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 4) {
                    ForEach(Array(row), id: \.self) { ch in
                        KeyCap(ch: ch, off: !offered.contains(ch) || spent.contains(ch), spent: spent.contains(ch), height: keyHeight) { play.type(ch) }
                    }
                    if row == rows.last { BackKey(height: keyHeight) { play.erase() } }
                }
            }
        }
    }
}

/// The card after a finished puzzle (a level, the daily or an event level): the same felt as the goals and the tutorials.
struct WinCard: View {
    @Environment(AppModel.self) private var app
    let play: PlayModel
    let world: Int, level: Int
    var settled = false
    @Environment(\.accessibilityReduceMotion) private var still
    @State private var shown = 0

    var body: some View {
        let a = play.session.award, daily = play.session.dailyAward, event = play.session.eventAward
        let stars = a?.stars ?? play.session.puzzle.state.stars
        ZStack {
            FinishedCard(title: play.model.level.hint, go: a != nil && level < Profile.pathLevels - 1 ? S.next : (daily != nil ? S.goalDone : S.toPath), settled: settled,
                         action: { if a != nil { app.home() } else { app.back() } }) { k in
                if a != nil {
                    HStack(spacing: 24 * k) { ForEach(0..<3, id: \.self) { i in StarPic(on: i < stars, size: (i == 1 ? 180 : 145) * k).scaleEffect(still || settled || i < shown ? 1 : 0.01) } }
                        .padding(.top, 20 * k)
                        .sensoryFeedback(.success, trigger: shown) { _, n in n == 3 }
                        .accessibilityElement(children: .ignore).accessibilityLabel(S.starsOf(min(stars, 3)))
                }
                if a?.rosette == true { Label(S.rosetteWon, systemImage: "rosette").font(.system(size: 60 * k, weight: .heavy, design: .rounded)).padding(.top, 16 * k) }
                Earnings(buttons: a?.buttons ?? daily?.buttons ?? event?.buttons ?? 0, note: note(a, daily, event), k: k)
            }
            if !still && !settled { Burst() }                              // every win: felt yarn balls, flowers and buttons fly
        }
        .task {
            if still { shown = 3; return }
            for i in 1...3 { try? await Task.sleep(nanoseconds: 220_000_000); withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) { shown = i } }
        }
    }

    /// What else the puzzle brought: something found, the run of days, or how far the event is.
    private func note(_ a: LevelAward?, _ d: DailyAward?, _ e: EventAward?) -> String {
        func found(_ c: Int) -> String { S.foundIt + " " + Content.shared.collectibles[c].name }
        if let d { return d.collectibles.first.map(found) ?? S.streak(d.streak) }
        if let e { return e.collectible.map { S.eventComplete + " " + found($0) } ?? S.eventLevels(e.done) }
        if let c = a?.collectible { return found(c) }
        return a?.finishedWorld == true ? S.worldDone : ""
    }
}
#endif
