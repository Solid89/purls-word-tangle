#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// Where each tile sits. One place for the maths, so the yarn and the tiles always line up.
struct BoardLayout {
    let width: CGFloat
    let rows: [Int]               // letters per row, bonus row last
    var cap: CGFloat = 52          // bigger squares on iPad
    var tile: CGFloat { min(cap, (width - 8) / CGFloat((rows.max() ?? 5)) - 6) }
    var gap: CGFloat { 6 }
    var rowGap: CGFloat { max(16, tile * 0.55) }     // room for the yarn between rows
    var bonusGap: CGFloat { 22 }
    func y(_ w: Int) -> CGFloat { tile / 2 + CGFloat(w) * (tile + rowGap) + (w == rows.count - 1 ? bonusGap : 0) }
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
            Theme.teal.ignoresSafeArea()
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

    /// Landscape (iPad, and now iPhone too): the board on the left, the keys and buttons on the right (the approved iPad layout).
    private var wide: Bool { size.width > size.height * 1.1 }
    private var big: Bool { size.width > 700 }

    var body: some View {
        let lv = play.model.level
        VStack(spacing: 8) {
            topBar(lv)
            if wide {
                HStack(alignment: .top, spacing: 18) {
                    boardView.frame(maxWidth: .infinity)
                    ViewThatFits(in: .vertical) {                          // scrolls only when a short iPhone screen needs it
                        rightColumn
                        ScrollView(.vertical, showsIndicators: false) { rightColumn }
                    }
                    .frame(maxWidth: big ? 560 : 430)
                }
            } else {
                boardView
                message
                if !play.session.isWon { pairsTray; Keyboard(play: play); actions }
            }
        }
        .frame(maxWidth: big && !wide ? 720 : .infinity)
        .padding(.horizontal, 8).padding(.vertical, 6)
        .background(GeometryReader { g in Color.clear.onAppear { size = g.size }.onChange(of: g.size) { _, s in size = s } })
        .focusable().focused($typing).onAppear { typing = true }
        .focusEffectDisabled()
        .onKeyPress(phases: .down) { press in keyboard(press) }
        .overlay { if play.session.isWon { WinCard(play: play, world: world, level: level) } }
        .overlay { if !app.profile.hasSeen(Seen.worldsTutorial) && !play.session.isWon { WorldsTutorial { app.update { $0.markSeen(Seen.worldsTutorial) } } } }
        .overlay {
            if play.outOf != nil {
                OutOfCard(hint: play.outKind == .hint, more: { play.outOf = nil; app.go(.store) }, close: { play.outOf = nil })
            }
        }
    }

    var rightColumn: some View {
        VStack(spacing: 12) { message; if !play.session.isWon { pairsTray; Keyboard(play: play); actions } }
    }

    var boardView: some View {
        GeometryReader { geo in
            let layout = BoardLayout(width: geo.size.width, rows: play.model.rows.map(\.count), cap: big ? 84 : (wide ? 40 : 52))
            ScrollView(.vertical, showsIndicators: false) {
                Board(play: play, layout: layout)
                    .frame(width: geo.size.width, height: layout.height)
                    .padding(.vertical, 6)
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

    func topBar(_ lv: Level) -> some View {
        HStack {
            RedHomeButton { app.home() }
                .buttonStyle(SquashStyle()).accessibilityLabel(S.back)
            VStack(spacing: 0) {
                Text(lv.title).font(.system(.title3, design: .rounded, weight: .heavy)).lineLimit(1).minimumScaleFactor(0.7)
                Text(lv.hint).font(.system(.footnote, design: .rounded)).lineLimit(1).minimumScaleFactor(0.7)
            }
            .frame(maxWidth: .infinity)
            .accessibilityElement(children: .combine).accessibilityAddTraits(.isHeader)
            ButtonsBalance(count: app.profile.buttons)
            PauseMenu()
        }
        .foregroundStyle(Theme.cream)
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

    var actions: some View {
        HStack(spacing: 10) {
            ActionButton(title: S.hint, symbol: "lightbulb.fill", badge: app.profile.hints, art: "button-hint") { play.hint() }
            ActionButton(title: S.check, symbol: "checkmark.circle.fill", badge: app.profile.checks, art: "button-check") { play.check() }
            ActionButton(title: S.undo, symbol: "arrow.uturn.backward", badge: nil, art: "button-undo") { play.undo() }
            ActionButton(title: S.erase, symbol: "delete.left.fill", badge: nil) { play.erase() }
        }
    }
}

struct ActionButton: View {
    let title: String, symbol: String, badge: Int?
    var art: String? = nil
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(spacing: 2) {
                if let art, PicCache.has(art) { Pic(art).frame(width: 40, height: 40) }      // Kelly's round felt button; the icon is in the art
                else { Image(systemName: symbol).font(.system(size: 22, weight: .bold)) }
                Text(title).font(.system(.caption, design: .rounded, weight: .heavy))
            }
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(RoundedRectangle(cornerRadius: 14).fill(art != nil && PicCache.has(art!) ? Color.clear : Theme.cream))
            .overlay(alignment: .topTrailing) {
                if let badge { Text("\(badge)").font(.system(size: 12, weight: .heavy, design: .rounded)).foregroundStyle(.white)
                    .padding(.horizontal, 6).padding(.vertical, 2).background(Capsule().fill(Theme.stitch)).offset(x: 4, y: -4) }
            }
            .foregroundStyle(Theme.ink)
        }
        .buttonStyle(SquashStyle(quiet: false)).accessibilityLabel(badge.map { "\(title), \($0)" } ?? title)
    }
}

/// The board: yarn behind, tiles on top.
struct Board: View {
    let play: PlayModel
    let layout: BoardLayout

    var body: some View {
        ZStack {
            ForEach(Array(play.model.links.enumerated()), id: \.offset) { _, k in
                YarnThread(path: yarnPath(k), hue: play.model.hue[play.model.root(k.w, k.i)] ?? 0, set: play.puzzle.lineIsOut(k), rope: play.model.n <= 3)
            }
            .allowsHitTesting(false)
            ForEach(Array(play.model.rows.enumerated()), id: \.offset) { w, row in
                ForEach(Array(row.enumerated()), id: \.offset) { i, _ in
                    TileView(play: play, cell: Cell(w, i), size: layout.tile)
                        .position(x: layout.x(w, i), y: layout.y(w))
                }
            }
            Label(S.bonusWord, systemImage: "star.fill")
                .font(.system(.caption, design: .rounded, weight: .heavy)).foregroundStyle(Theme.gold)
                .position(x: layout.width / 2, y: layout.y(play.model.n) - layout.tile / 2 - 12)
        }
    }

    /// Matching letters in neighbouring rows are ALWAYS joined; the line is bolder once its letter is set.
    func yarnPath(_ k: PurlCore.Link) -> Path {
        let t = layout.tile
        var path = Path()
        if k.side {
            let a = CGPoint(x: layout.x(k.w, k.i) + t / 2 - 2, y: layout.y(k.w)), b = CGPoint(x: layout.x(k.w, k.j) - t / 2 + 2, y: layout.y(k.w))
            path.move(to: a); path.addLine(to: b)
        } else {
            let a = CGPoint(x: layout.x(k.w, k.i), y: layout.y(k.w) + t / 2), b = CGPoint(x: layout.x(k.w + 1, k.j), y: layout.y(k.w + 1) - t / 2)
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
    @State private var pulled: CGFloat?
    @Environment(\.accessibilityReduceMotion) private var still

    var body: some View {
        let colour = Yarn.colour(hue), dash = Yarn.dash(hue)
        ZStack {
            YarnPath(path: path).stroke(colour.opacity(0.55), style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: dash))
            #if canImport(ImageIO)
            if rope { RopeStroke(path: path, hue: hue, upTo: pulled ?? (set ? 1 : 0), width: 12) }
            else { bold(colour, dash) }
            #else
            bold(colour, dash)
            #endif
        }
        .onChange(of: set) { _, now in
            if !now { pulled = nil; return }
            if still { pulled = nil; return }
            pulled = 0
            withAnimation(.easeOut(duration: 0.4)) { pulled = 1 }
        }
    }
}

extension YarnThread {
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
        Button { play.tap(cell) } label: {
            ZStack {
                Pic(tileArt(locked: locked, shut: shut, selected: selected, bonus: cell.w == m.n)) {
                    ZStack {
                        RoundedRectangle(cornerRadius: size * 0.22).fill(fill(locked: locked, shut: shut))
                        RoundedRectangle(cornerRadius: size * 0.22).inset(by: 3)
                            .stroke(Theme.stitch.opacity(0.8), style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
                        if selected { RoundedRectangle(cornerRadius: size * 0.22).stroke(Theme.ink, lineWidth: 3) }
                    }
                }
                .frame(width: size, height: size)
                if shut { Image(systemName: seed ? "leaf.fill" : "snowflake").font(.system(size: size * 0.42)).foregroundStyle(Theme.cream) }
                else if let value {
                    Text(String(value)).font(.system(size: size * 0.55, weight: .heavy, design: .rounded)).foregroundStyle(bad ? Theme.stitch : Theme.ink)
                        .id(value).transition(still ? .identity : .scale(scale: 0.3).combined(with: .opacity))
                }
                if cog != nil && !shut { Image(systemName: "gearshape.fill").font(.system(size: size * 0.24)).foregroundStyle(Theme.gold).offset(x: size * 0.28, y: -size * 0.28) }
                if bad { Image(systemName: "xmark").font(.system(size: size * 0.3, weight: .bold)).foregroundStyle(Theme.stitch).offset(x: -size * 0.28, y: -size * 0.28) }
                if locked && !shut { Image(systemName: "lock.fill").font(.system(size: size * 0.18)).foregroundStyle(Theme.ink.opacity(0.5)).offset(x: size * 0.3, y: size * 0.3) }
            }
            .frame(width: size, height: size)
            .animation(still ? nil : .spring(response: 0.28, dampingFraction: 0.5), value: value)
        }
        .buttonStyle(SquashStyle(quiet: false))
        .modifier(Shake(t: bad && !still ? 1 : 0))
        .animation(bad && !still ? .linear(duration: 0.35) : nil, value: bad)
        .scaleEffect(pop ? 1.14 : 1)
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

    /// Kelly's tile art: set letters on gold, the picked square on its own tile, the bonus row on the star tile, wrapped for shut ones.
    func tileArt(locked: Bool, shut: Bool, selected: Bool, bonus: Bool) -> String {
        if shut { return "tile-wrapped" }
        if selected { return "tile-selected" }
        if locked { return "tile-gold" }
        return bonus ? "tile-star" : "tile-normal"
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
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            label
        }
        .buttonStyle(SquashStyle(quiet: false))
        .accessibilityLabel(String(ch) + (spent ? ", all used" : ""))
    }
    private var label: some View {
        Text(String(ch)).font(.system(.title3, design: .rounded, weight: .heavy))
            .frame(maxWidth: .infinity, minHeight: 42)
            .background(back)
            .foregroundStyle(off ? Theme.cream.opacity(0.8) : Theme.ink)
            .overlay { if spent { Rectangle().fill(Theme.cream.opacity(0.6)).frame(height: 2).rotationEffect(.degrees(-20)) } }
    }
    private var back: some View {
        Pic(off ? "key-used" : "key-normal") { RoundedRectangle(cornerRadius: 9).fill(off ? Theme.deepTeal : Theme.cream) }
    }
}

/// The backspace key: clears the selected square.
struct BackKey: View {
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Image(systemName: "delete.left.fill").font(.system(.title3, weight: .bold))
                .frame(maxWidth: .infinity, minHeight: 42)
                .background(Pic("key-backspace") { RoundedRectangle(cornerRadius: 9).fill(Theme.gold) })
                .foregroundStyle(Theme.ink)
        }
        .buttonStyle(SquashStyle(quiet: false)).accessibilityLabel(S.erase)
    }
}

/// On-screen keyboard. Letters with every square solved are struck through; Moonrock Mile offers only floating rocks.
struct Keyboard: View {
    let play: PlayModel
    private let rows = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]

    var body: some View {
        let offered = Set(play.session.keyboardLetters()), spent = play.puzzle.spentLetters()
        VStack(spacing: 6) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 4) {
                    ForEach(Array(row), id: \.self) { ch in
                        KeyCap(ch: ch, off: !offered.contains(ch) || spent.contains(ch), spent: spent.contains(ch)) { play.type(ch) }
                    }
                    if row == rows.last { BackKey { play.erase() } }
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
