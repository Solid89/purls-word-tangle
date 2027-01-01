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

/// Yarn colours: colour plus a stitch pattern, so a joined thread is never told apart by colour alone.
enum Yarn {
    /// Same order as `RopeArt.names`: red, teal, purple, gold, pink, green, blue, orange.
    static let colours: [Color] = [
        Color(red: 0.90, green: 0.27, blue: 0.27), Color(red: 0.16, green: 0.62, blue: 0.60), Color(red: 0.60, green: 0.36, blue: 0.77),
        Color(red: 0.95, green: 0.70, blue: 0.12), Color(red: 0.93, green: 0.42, blue: 0.62), Color(red: 0.52, green: 0.65, blue: 0.15),
        Color(red: 0.25, green: 0.45, blue: 0.80), Color(red: 0.95, green: 0.50, blue: 0.10),
    ]
    static let dashes: [[CGFloat]] = [[], [10, 5], [2, 6], [14, 4, 2, 4], [], [8, 3], [3, 3], [12, 3, 3, 3]]
    static func colour(_ hue: Int) -> Color { colours[hue % colours.count] }
    static func dash(_ hue: Int) -> [CGFloat] { dashes[hue % dashes.count] }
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
            GeometryReader { g in MapKnit(screen: g.size) }.ignoresSafeArea()
            if let play {
                PuzzleBody(play: play, world: world, level: level)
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
                if !play.session.isWon { pairsTray; Keyboard(play: play, keyHeight: big ? 64 : 44); actions }
            }
        }
        .frame(maxWidth: big && !wide ? 720 : .infinity)
        .padding(.horizontal, 8).padding(.vertical, 6)
        .background(GeometryReader { g in Color.clear.onAppear { size = g.size }.onChange(of: g.size) { _, s in size = s } })
        .focusable().focused($typing).onAppear { typing = true }
        .focusEffectDisabled()
        .onKeyPress(phases: .down) { press in keyboard(press) }
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                if !still && !needsTutorial { play.idle() }
            }
        }
        .overlay { if play.session.isWon { WinCard(play: play, world: world, level: level) } }
        .overlay { if needsTutorial { WorldsTutorial(world: world) { app.update { $0.markSeen(WorldsTutorial.id(world)) } } } }
        .overlay {
            if play.outOf != nil {
                OutOfCard(hint: play.outKind == .hint, more: { play.outOf = nil; app.go(.store) }, close: { play.outOf = nil })
            }
        }
    }

    var rightColumn: some View {
        VStack(spacing: big ? 34 : 8) { message; if !play.session.isWon { pairsTray; Keyboard(play: play, keyHeight: big ? 64 : 38); actions } }
    }

    /// The big cream felt card the word rows sit on.
    var boardCard: some View {
        ZStack {
            NineSlice(name: "p-board", cap: 60, scale: big ? 2.4 : 3.2).feltShadow(big ? 1.6 : 1)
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
        if level >= 0, world >= 0 { return (Content.shared.worlds[world].name, S.level(level + 1), min(app.profile.rate[world][level], 3)) }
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
            Text(lv.hint).font(.system(size: big ? 20 : 13, weight: .semibold, design: .rounded)).foregroundStyle(Theme.cream.opacity(0.9))
                .lineLimit(1).minimumScaleFactor(0.6)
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
            ForEach(Array(play.model.links.filter { $0.w < play.model.n }.enumerated()), id: \.offset) { _, k in
                YarnThread(path: yarnPath(k), hue: RopeArt.order[(play.model.hue[play.model.root(k.w, k.i)] ?? 0) % 8], set: play.puzzle.lineIsOut(k), rope: true, ropeWidth: max(11, layout.tile * 0.3))
            }
            .allowsHitTesting(false)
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

    /// Matching letters in neighbouring rows are ALWAYS joined; the rope runs from one square's middle to the other's, under the squares.
    func yarnPath(_ k: PurlCore.Link) -> Path {
        var path = Path()
        if k.side {
            let a = CGPoint(x: layout.x(k.w, k.i), y: layout.y(k.w)), b = CGPoint(x: layout.x(k.w, k.j), y: layout.y(k.w))
            // a double letter: a loop hanging under the two squares (over them in the first row)
            let dy = layout.tile * (k.w == 0 && layout.rows.count > 1 ? -1.05 : 1.05)
            path.move(to: a); path.addCurve(to: b, control1: CGPoint(x: a.x, y: a.y + dy), control2: CGPoint(x: b.x, y: b.y + dy))
        } else {
            let a = CGPoint(x: layout.x(k.w, k.i), y: layout.y(k.w)), b = CGPoint(x: layout.x(k.w + 1, k.j), y: layout.y(k.w + 1))
            let mid = (a.y + b.y) / 2
            path.move(to: a); path.addCurve(to: b, control1: CGPoint(x: a.x, y: mid), control2: CGPoint(x: b.x, y: mid))
        }
        return path
    }
}

struct YarnPath: Shape {
    let path: Path
    func path(in rect: CGRect) -> Path { path }
}

/// One joined thread: a thin line always, and when its letter is set the bold stitch is pulled along it from the
/// top square to the bottom one. Reduce Motion shows it at once.
struct YarnThread: View {
    let path: Path, hue: Int, set: Bool
    var rope = false
    var ropeWidth: CGFloat = 12
    private var bleed: CGFloat { ropeWidth * 4 }       // the drawing reaches past the rows, so a loop on the last row is not cut off
    @State private var pulled: CGFloat?
    @Environment(\.accessibilityReduceMotion) private var still

    var body: some View {
        let colour = Yarn.colour(hue), dash = Yarn.dash(hue)
        ZStack {
            #if canImport(ImageIO)
            if rope { RopeStroke(path: path.offsetBy(dx: bleed, dy: bleed), hue: hue, upTo: pulled ?? 1, width: ropeWidth).padding(-bleed).shadow(color: .black.opacity(0.35), radius: 2, x: 0, y: 2) }
            else { thin(colour, dash); bold(colour, dash) }
            #else
            thin(colour, dash); bold(colour, dash)
            #endif
        }
        .onChange(of: set) { _, now in
            if !now { pulled = nil; return }
            if still { pulled = nil; return }
            pulled = 0.5                                              // the rope is pulled tight along itself
            withAnimation(.easeOut(duration: 0.4)) { pulled = 1 }
        }
    }
}

extension YarnThread {
    func thin(_ colour: Color, _ dash: [CGFloat]) -> some View {
        YarnPath(path: path).stroke(colour.opacity(0.55), style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: dash))
    }
    func bold(_ colour: Color, _ dash: [CGFloat]) -> some View {
        YarnPath(path: path).trim(from: 0, to: pulled ?? (set ? 1 : 0))
            .stroke(colour, style: StrokeStyle(lineWidth: 5, lineCap: .round, dash: dash))
    }
}

/// A short side-to-side wobble: a wrong square shakes its head once.
struct Shake: GeometryEffect {
    var t: CGFloat
    var animatableData: CGFloat { get { t } set { t = newValue } }
    func effectValue(size: CGSize) -> ProjectionTransform { ProjectionTransform(CGAffineTransform(translationX: 6 * sin(t * .pi * 4), y: 0)) }
}

struct TileView: View {
    let play: PlayModel
    let cell: Cell
    let size: CGFloat
    @Environment(\.accessibilityReduceMotion) private var still
    @State private var pop = false      // the little bounce when a square locks in (a ripple along the word)

    var body: some View {
        let p = play.puzzle, m = play.model
        let r = m.root(cell.w, cell.i)
        let shut = p.shut(cell.w, cell.i) && !p.state.won
        let cog = m.cog[r]
        let locked = p.lock(cell.w, cell.i)
        let selected = !p.state.won && p.state.sel == cell && !locked
        let bad = p.state.bad.contains(r)
        let value = shut ? nil : p.value(cell.w, cell.i)
        let seed = cell.w < m.n && cell.w >= p.grown()
        let inBonus = cell.w < m.n && m.rows[m.n].contains(m.rows[cell.w][cell.i])       // this letter is in the bonus word too
        let tileH = size * 0.92
        Button { play.tap(cell) } label: {
            ZStack {
                Pic(tileArt(locked: locked, shut: shut)) {
                    RoundedRectangle(cornerRadius: size * 0.22).fill(fill(locked: locked, shut: shut))
                }
                .frame(width: size, height: tileH)
                .feltShadow(size / 70, strength: 0.8)
                if selected {
                    RoundedRectangle(cornerRadius: size * 0.2).stroke(Ink.orange, lineWidth: max(3, size * 0.07)).frame(width: size * 1.06, height: tileH * 1.1)
                        .overlay(RoundedRectangle(cornerRadius: size * 0.2).inset(by: size * 0.05).stroke(.white.opacity(0.9), lineWidth: 1.5).frame(width: size * 1.06, height: tileH * 1.1))
                        .shadow(color: Ink.orange.opacity(0.55), radius: size * 0.1)
                }
                if shut { Image(systemName: seed ? "leaf.fill" : "snowflake").font(.system(size: size * 0.42)).foregroundStyle(Theme.cream) }
                else if let value {
                    Text(String(value)).font(.system(size: size * 0.52, weight: .heavy, design: .rounded))
                        .foregroundStyle(letterColour(locked: locked, bad: bad)).shadow(color: .black.opacity(locked ? 0 : 0.35), radius: 0, y: 1)
                        .id(value).transition(still ? .identity : .scale(scale: 0.3).combined(with: .opacity))
                }
                if inBonus && !shut { Pic("p-star").frame(width: size * 0.3, height: size * 0.3).feltShadow(size / 120).offset(x: size * 0.36, y: -tileH * 0.4) }
                if cog != nil && !shut { Image(systemName: "gearshape.fill").font(.system(size: size * 0.24)).foregroundStyle(Theme.gold).offset(x: size * 0.28, y: -size * 0.28) }
                if bad { Image(systemName: "xmark").font(.system(size: size * 0.3, weight: .bold)).foregroundStyle(Theme.cream).offset(x: -size * 0.28, y: -size * 0.28) }
            }
            .frame(width: size, height: size)
            .animation(still ? nil : .spring(response: 0.28, dampingFraction: 0.5), value: value)
        }
        .buttonStyle(SquashStyle(quiet: false))
        .modifier(Shake(t: bad && !still ? 1 : 0))
        .animation(bad && !still ? .linear(duration: 0.35) : nil, value: bad)
        .scaleEffect(pop ? 1.14 : 1).rotationEffect(.degrees(pop ? (cell.i % 2 == 0 ? -12 : 12) : 0)).offset(y: pop ? -size * 0.28 : 0)     // the word's little dance
        .onChange(of: locked) { _, now in
            guard now, !still else { return }
            let wait = Double(cell.i) * 0.06                                   // each square a beat after the one before it
            withAnimation(.spring(response: 0.22, dampingFraction: 0.4).delay(wait)) { pop = true }
            Task { try? await Task.sleep(nanoseconds: UInt64((wait + 0.2) * 1_000_000_000)); withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) { pop = false } }
        }
        .sensoryFeedback(.impact(flexibility: .soft), trigger: value)
        .sensoryFeedback(.success, trigger: locked) { _, now in now && cell.i == 0 }     // one buzz per word, not one per square
        .sensoryFeedback(.error, trigger: bad) { _, now in now }
        .accessibilityLabel(label(shut: shut, seed: seed, value: value, locked: locked))
    }

    /// Kelly's tiles: a set letter sits on cream felt, an empty square is a coloured frame, a shut one stays wrapped.
    func tileArt(locked: Bool, shut: Bool) -> String {
        if shut { return "tile-wrapped" }
        if locked { return "p-t-cream" }
        if cell.w >= play.model.n { return "p-t-f0" }                                // the bonus squares are all coral
        let rows = [[6, 3, 0, 1, 2], [1, 3, 2, 6, 0], [0, 3, 1, 2, 6]]               // gold, coral, teal, purple and blue, as in the mockup
        return "p-t-f\(rows[cell.w % 3][cell.i % 5])"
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

/// The level-complete card: solid felt, never a pale wash over the board.
struct WinCard: View {
    @Environment(AppModel.self) private var app
    let play: PlayModel
    let world: Int, level: Int
    @Environment(\.accessibilityReduceMotion) private var still
    @State private var shown = 0

    var body: some View {
        let a = play.session.award
        let stars = play.session.puzzle.state.stars
        ZStack {
            Color.black.opacity(0.45).ignoresSafeArea()
            if a?.rosette == true && !still { Burst().offset(y: -120) }                       // buttons burst out for a rosette
            StitchedCard(radius: 28) {
                VStack(spacing: 14) {
                    PurlPose(a?.rosette == true ? "surprised" : "happy", height: 96)
                    Text(S.levelDone).font(.system(.title, design: .rounded, weight: .heavy))
                    Pic("rope-knot").frame(width: 44, height: 44).accessibilityHidden(true)           // the thread tied off: the level is finished
                    HStack(spacing: 6) {
                        ForEach(0..<3, id: \.self) { i in
                            let on = i < (a?.stars ?? stars)
                            StarPic(on: on, size: 40)
                                .scaleEffect(still || i < shown ? 1 : 0.01)
                        }
                    }
                    .sensoryFeedback(.success, trigger: shown) { _, n in n == 3 }
                    .accessibilityLabel(S.starsOf(min(a?.stars ?? stars, 3)))
                    if let a { Text(S.earned(a.buttons)).font(.system(.title3, design: .rounded, weight: .bold)) }
                    if a?.rosette == true { Label(S.rosetteWon, systemImage: "rosette").font(.system(.title3, design: .rounded, weight: .heavy)).foregroundStyle(Theme.stitch) }
                    if let c = a?.collectible { Text(S.foundIt + " " + Content.shared.collectibles[c].name).font(.system(.headline, design: .rounded, weight: .bold)) }
                    if a?.finishedWorld == true { Text(S.worldDone).font(.system(.headline, design: .rounded, weight: .heavy)) }
                    if let e = play.session.eventAward {
                        Text(S.earned(e.buttons)).font(.system(.title3, design: .rounded, weight: .bold))
                        if let c = e.collectible { Text(S.eventComplete + " " + S.foundIt + " " + Content.shared.collectibles[c].name).font(.system(.headline, design: .rounded, weight: .heavy)).multilineTextAlignment(.center) }
                        else { Text(S.eventLevels(e.done)).font(.system(.subheadline, design: .rounded)) }
                    }
                    if let d = play.session.dailyAward { Text(S.dailyEarned(d.buttons, d.streak)).font(.system(.title3, design: .rounded, weight: .bold)) }
                    if let next = play.session.nextLevel(profile: app.profile) {
                        Button(S.next) { app.back(); app.go(.play(world, next)) }.buttonStyle(.borderedProminent)
                    }
                    Button(S.toPath) { app.back() }.buttonStyle(.bordered)
                }
                .foregroundStyle(Theme.ink).padding(.horizontal, 12)
            }
            .padding(36)
        }
        .task {
            if still { shown = 3; return }
            for i in 1...3 { try? await Task.sleep(nanoseconds: 220_000_000); withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) { shown = i } }
        }
    }
}
#endif
