import Foundation

/// What a puzzle says to the player. Presentation maps these to externalised English strings.
public enum PuzzleMessage: Equatable, Sendable {
    case noMore(Character)           // every square of that letter is already solved
    case onlyCogsLeft
    case pickCandyPair
    case noRockFloating(Character)   // Moonrock Mile: that letter is not floating here
    case pairUsedUp
    case pairDoesNotFit
    case notQuite
    case tryACog
    case cogLetters(String)
    case nothingToUndo
    case lettersWrong(Int)
    case allGood
    case stillFrozen
    case stillASeed
}

extension PuzzleMessage {
    /// The English text the web build shows. The app moves these to its externalised strings file.
    public var text: String {
        switch self {
        case .noMore(let c): return "No more \(c) in this puzzle"
        case .onlyCogsLeft: return "Only cogs left to turn"
        case .pickCandyPair: return "Pick a pair of candies"
        case .noRockFloating(let c): return "No \(c) floating here"
        case .pairUsedUp: return "That pair is used up"
        case .pairDoesNotFit: return "That pair doesn\u{2019}t fit there"
        case .notQuite: return "Not quite that word"
        case .tryACog: return "Not yet. Try a cog?"
        case .cogLetters(let s): return "Cog letters: " + s.map(String.init).joined(separator: " ")
        case .nothingToUndo: return "Nothing to undo"
        case .lettersWrong(let n): return n > 1 ? "\(n) letters are wrong" : "1 letter is wrong"
        case .allGood: return "All good so far"
        case .stillFrozen: return "Still frozen"
        case .stillASeed: return "Still a seed"
        }
    }
}

/// The player's progress through one puzzle. Pure value; `Puzzle` mutates it.
public struct PuzzleState: Equatable, Sendable {
    public var val: [Int: Character] = [:]   // by root square
    public var fixed: Set<Int> = []          // roots set for good (given, hinted, dropped or melted)
    public var sel: Cell = Cell(0, 0)
    public var used = 0                      // hints used this puzzle
    public var early = 0                     // bonus letters typed before they dropped in
    public var won = false
    public var bad: Set<Int> = []            // roots a check found wrong
    public var message: PuzzleMessage?
    public var cogAt: Cell?                  // the cog just turned
    var hist: [Snapshot] = []
    struct Snapshot: Equatable, Sendable { var val: [Int: Character]; var fixed: Set<Int>; var sel: Cell; var early: Int }

    /// Stars kept: three, minus one for every hint used, never below one.
    public var stars: Int { max(1, 3 - used) }
}

/// Everything that happened because of one move, in the order a screen should show it.
public struct MoveOutcome: Equatable, Sendable {
    public var changed: [Cell] = []          // squares that now show a different value (typed, joined copies, cog twins)
    public var solvedWords: [Int] = []       // words that became right this move, bonus word index = n
    public var thawed: [Cell] = []           // Glimmer Glacier squares that melted
    public var sprouted: [Int] = []          // Clay Garden words that opened
    public var drops: [BonusDrop] = []       // bonus letters dropping from a found word
    public var shared: [Thread] = []         // bonus word solved: its letters appear on the board
    public var earlyBonus = false            // the bonus word was typed before its letters dropped
    public var starLost = false              // a hint cost a star
    public var usedHint = false
    public var won = false

    public struct BonusDrop: Equatable, Sendable { public var from: Cell; public var bonusIndex: Int }
    public struct Thread: Equatable, Sendable { public var root: Int; public var cells: [Cell] }
}

/// One puzzle being played: the rules of the web build's game, ported. UI-free and deterministic.
public struct Puzzle: Sendable {
    public let model: PuzzleModel
    public private(set) var state: PuzzleState

    // MARK: start

    public enum Deal { case fresh, solved }

    public init(level: Level, world: String, away: Bool = false, deal: Deal = .fresh) {
        model = PuzzleModel(level: level, world: world, away: away)
        state = PuzzleState()
        for (r, o) in model.cog { state.val[r] = o[0] }
        for c in level.given { let r = model.root(c.w, c.i); state.val[r] = model.letter(c); state.fixed.insert(r) }
        if deal == .solved {
            for (w, t) in model.rows.enumerated() { for (i, ch) in t.enumerated() { state.val[model.root(w, i)] = ch } }
            state.won = true
        } else { state.sel = free(from: 0) }
        _ = melt()
        _ = stars(fresh: [])
    }

    /// Restore a saved puzzle (the saved word letters must match this level).
    public init(level: Level, world: String, away: Bool = false, saved: PuzzleState) {
        self.init(level: level, world: world, away: away)
        state.val = saved.val; state.fixed = saved.fixed; state.used = saved.used; state.early = saved.early
        state.sel = saved.sel; state.won = saved.won
    }

    // MARK: reading the board

    private var m: PuzzleModel { model }
    public func value(_ w: Int, _ i: Int) -> Character? { state.val[m.root(w, i)] }
    public func isRight(word w: Int) -> Bool { m.rows[w].enumerated().allSatisfy { state.val[m.root(w, $0.offset)] == $0.element } }
    /// Clay Garden: two words are open at first; each solved word lets one more sprout.
    public func grown() -> Int {
        guard m.seeds else { return m.n }
        var g = 2
        while g < m.n && (0..<g).filter({ isRight(word: $0) }).count >= g - 1 { g += 1 }
        return g
    }
    public func ok(_ w: Int) -> Bool { (w == m.n || w < grown()) && isRight(word: w) }
    func iced(_ w: Int, _ i: Int) -> Bool { m.ice.contains(w * 10 + i) && state.val[m.root(w, i)] == nil }
    /// Under ice, or still a seed: cannot be played.
    public func shut(_ w: Int, _ i: Int) -> Bool { iced(w, i) || (w < m.n && w >= grown()) }
    /// Set for good: given, hinted, dropped, or part of a solved word.
    public func lock(_ w: Int, _ i: Int) -> Bool {
        let r = m.root(w, i)
        if state.fixed.contains(r) { return true }
        for v in m.rows.indices where ok(v) { for j in m.rows[v].indices where m.root(v, j) == r { return true } }
        return false
    }
    public var isMainSolved: Bool { (0..<m.n).allSatisfy { ok($0) } }
    public var isSolved: Bool { isMainSolved && ok(m.n) }

    /// Is this yarn line visible? (Cog lines in some words stay hidden until the cog is set.)
    public func lineIsOut(_ k: Link) -> Bool {
        let r = m.root(k.w, k.i)
        return state.val[r] != nil && (k.side || m.cog[r] == nil || !(m.level.cogLineWords ?? []).contains(k.w) || lock(k.w, k.i))
    }

    /// Letters with every square solved (it never reveals whether a guess is right).
    public func spentLetters() -> Set<Character> {
        var open = Set<Character>(), done = Set<Character>()
        for (w, t) in m.rows.enumerated() { for (i, c) in t.enumerated() { if lock(w, i) { done.insert(c) } else { open.insert(c) } } }
        return done.subtracting(open)
    }

    /// Bonus letters still to drop in.
    public func blanks() -> Int {
        Set((0..<m.rows[m.n].count).map { m.root(m.n, $0) }.filter { !state.fixed.contains($0) }).count
    }

    // MARK: finding squares

    /// The order to look through the words: this one first, the bonus word last and only when its turn comes.
    func order(from w: Int) -> [Int] {
        let v = Array(0..<m.n)
        let o = w >= m.n ? [m.n] + v : Array(v[w...]) + Array(v[..<w])
        let g = grown()
        let up = o.filter { $0 == m.n || $0 < g }
        return (w < m.n && isMainSolved) ? up + [m.n] : up
    }

    /// The next square to play.
    public func free(from w: Int) -> Cell {
        let o = order(from: w)
        for v in o { for i in m.rows[v].indices where state.val[m.root(v, i)] == nil && !shut(v, i) { return Cell(v, i) } }
        for wantCog in [false, true] {
            for v in o { for i in m.rows[v].indices where !lock(v, i) && !shut(v, i) && (m.cog[m.root(v, i)] != nil) == wantCog { return Cell(v, i) } }
        }
        return Cell(w, 0)
    }

    func firstWrong(from w: Int) -> Cell? {
        for v in order(from: w) { for i in m.rows[v].indices where state.val[m.root(v, i)] != m.rows[v][i] && !shut(v, i) { return Cell(v, i) } }
        return nil
    }

    // MARK: world twists

    /// Glimmer Glacier: ice melts once the squares beside it are right.
    mutating func melt() -> [Cell] {
        var out: [Cell] = []
        for id in m.ice.sorted() {
            let w = id / 10, i = id % 10
            guard iced(w, i) else { continue }
            let beside = [i - 1, i + 1].allSatisfy { j in j < 0 || j >= m.rows[w].count || state.val[m.root(w, j)] == m.rows[w][j] }
            guard beside else { continue }
            let r = m.root(w, i); state.val[r] = m.rows[w][i]; state.fixed.insert(r); out.append(Cell(w, i))
        }
        return out
    }

    /// Moonrock Mile: one rock per letter that is not on the board from the start, in a fixed order per level.
    public func rocks() -> [Character] {
        var out = Set<Character>()
        for c in m.level.given + (m.level.ice ?? []) { out.insert(m.letter(c)) }
        let a = Set(m.level.words.joined()).subtracting(out).sorted()
        return a.enumerated().map { (i, c) in (key: (i * 7 + m.level.title.count) % 11, i: i, c: c) }
            .sorted { $0.key != $1.key ? $0.key < $1.key : $0.i < $1.i }.map { $0.c }
    }

    /// Sugar Cliffs: the pairs of candies on offer, sorted by letters.
    public func sweets() -> [(cell: Cell, pair: String)] {
        (m.level.pairs ?? []).map { (cell: $0, pair: String(m.rows[$0.w][$0.i...$0.i + 1])) }.sorted { $0.pair < $1.pair }
    }

    // MARK: stars (bonus letters dropping in) and the shared bonus word

    mutating func stars(fresh: [Int]) -> [MoveOutcome.BonusDrop] {
        var out: [MoveOutcome.BonusDrop] = []
        let B = m.n
        let found = (0..<m.n).filter { ok($0) }
        var seen = Set<Int>(); var slots: [(c: Character, j: Int, r: Int)] = []
        for (j, c) in m.rows[B].enumerated() { let r = m.root(B, j); if seen.insert(r).inserted { slots.append((c, j, r)) } }
        for s in slots {
            if state.fixed.contains(s.r) { continue }
            var tiles: [Cell] = []
            for w in found { for (i, x) in m.rows[w].enumerated() where x == s.c { tiles.append(Cell(w, i)) } }
            let used = slots.filter { $0.c == s.c && state.fixed.contains($0.r) }.count
            if tiles.count <= used { continue }
            let had = state.val[s.r] == s.c
            state.val[s.r] = s.c; state.fixed.insert(s.r)
            if had { continue }
            if let from = tiles.last(where: { fresh.contains($0.w) }) { out.append(.init(from: from, bonusIndex: s.j)) }
        }
        return out
    }

    /// The bonus word is solved: all its letters are set on the board too. Returns the threads that changed.
    mutating func share() -> [MoveOutcome.Thread] {
        guard ok(m.n) else { return [] }
        let has = Set(m.rows[m.n])
        var changed = Set<Int>()
        for (w, t) in m.rows.prefix(m.n).enumerated() { for (i, c) in t.enumerated() where has.contains(c) {
            let r = m.root(w, i)
            if state.val[r] != c { changed.insert(r) }
            state.val[r] = c; state.fixed.insert(r)
        } }
        var by: [Int: [Cell]] = [:]
        for (w, t) in m.rows.prefix(m.n).enumerated() { for i in t.indices { let r = m.root(w, i); if changed.contains(r) { by[r, default: []].append(Cell(w, i)) } } }
        return by.map { MoveOutcome.Thread(root: $0.key, cells: $0.value) }
            .sorted { ($0.cells[0].w, $0.cells[0].i) < ($1.cells[0].w, $1.cells[0].i) }
    }

    // MARK: moves

    private mutating func snapshot(trim: Bool = true) { state.hist = (trim ? Array(state.hist.suffix(40)) : state.hist) + [.init(val: state.val, fixed: state.fixed, sel: state.sel, early: state.early)] }
    private mutating func say(_ m: PuzzleMessage) { state.message = m }

    /// Typing a letter into the selected square.
    @discardableResult
    public mutating func put(_ ch: Character) -> MoveOutcome? {
        guard !state.won else { return nil }
        let (w, i) = (state.sel.w, state.sel.i)
        if lock(w, i) { return nil }
        if spentLetters().contains(ch) { say(.noMore(ch)); return nil }
        if m.cog[m.root(w, i)] != nil { say(.onlyCogsLeft); return nil }
        if m.mate[w * 10 + i] != nil { say(.pickCandyPair); return nil }
        if m.rocky && w != m.n && !rocks().contains(ch) { say(.noRockFloating(ch)); return nil }
        return set(w, i, ch)
    }

    /// Sugar Cliffs: put a pair of candies into the two stuck squares at the selection.
    @discardableResult
    public mutating func stick(_ pair: String) -> MoveOutcome? {
        let (w, i) = (state.sel.w, state.sel.i)
        guard !state.won, let j = m.mate[w * 10 + i], let x = sweets().first(where: { $0.pair == pair }) else { return nil }
        let a = min(i, j), t = Array(pair)
        if lock(w, a) && lock(w, a + 1) { return nil }
        if lock(x.cell.w, x.cell.i) && lock(x.cell.w, x.cell.i + 1) { say(.pairUsedUp); return nil }
        for q in 0...1 where lock(w, a + q) && state.val[m.root(w, a + q)] != t[q] { say(.pairDoesNotFit); return nil }
        return set(w, i, t[i - a], more: [(w, j, t[j - a])])
    }

    /// Brassworks: a cog steps on to its next letter (and every cog joined to it turns too).
    @discardableResult
    public mutating func turnCog(_ w: Int, _ i: Int) -> MoveOutcome? {
        guard let o = m.cog[m.root(w, i)], !state.won, !lock(w, i) else { return nil }
        let at = o.firstIndex(of: state.val[m.root(w, i)] ?? " ") ?? -1
        return set(w, i, o[(at + 1) % o.count])
    }

    public enum Tap: Equatable, Sendable { case blocked, turned, selected }

    /// A tap on a square, with the web build's rules: frozen or seed squares say so, an unset cog turns,
    /// a locked square sends the cursor to the next free square, anything else is selected.
    @discardableResult
    public mutating func tap(_ c: Cell) -> Tap {
        let (r, i) = (c.w, c.i)
        if shut(r, i) && !state.won { say((r < m.n && r >= grown()) ? .stillASeed : .stillFrozen); return .blocked }
        if m.cog[m.root(r, i)] != nil && !lock(r, i) && !state.won { _ = turnCog(r, i); return .turned }
        state.message = nil; state.cogAt = nil
        state.sel = lock(r, i) ? (ok(r) ? state.sel : free(from: r)) : c
        return .selected
    }

    /// The core move. `free` is a hint: the letter is set for good and costs a hint.
    mutating func set(_ w: Int, _ i: Int, _ ch: Character, free: Bool = false, more: [(Int, Int, Character)] = []) -> MoveOutcome {
        let old = self
        let r = m.root(w, i), cog = m.cog[r]
        var out = MoveOutcome()
        snapshot()
        state.val[r] = ch; state.bad = []; state.message = nil
        state.cogAt = (cog != nil && !free) ? Cell(w, i) : nil
        out.changed = m.cells(ofRoot: r)
        for (v, j, c) in more { let z = m.root(v, j); state.val[z] = c; if free { state.fixed.insert(z) }; out.changed.append(Cell(v, j)) }
        if free { state.fixed.insert(r); state.used += 1; out.usedHint = true }
        if m.rocky && w != m.n { // its rock leaves the square it was in
            for (v, t) in m.rows.prefix(m.n).enumerated() { for j in t.indices { let z = m.root(v, j); if z != r && !state.fixed.contains(z) && state.val[z] == ch { state.val[z] = nil } } }
        }
        out.thawed += melt()
        let fresh = m.rows.indices.filter { !old.ok($0) && ok($0) }
        out.sprouted = Array(old.grown()..<max(old.grown(), grown()))
        var drops = stars(fresh: fresh)
        let early = w == m.n && !free && fresh.contains(m.n)
        if early { state.early = old.blanks(); out.earlyBonus = true }
        let bonusDone = fresh.contains(m.n) || (!drops.isEmpty && ok(m.n))
        var solved = fresh
        if bonusDone { // the solved bonus word fills in the squares with a star, one thread after another
            let before = (0..<m.n).map { ok($0) }
            out.shared = share()
            out.thawed += melt()
            for v in 0..<m.n where !before[v] && ok(v) && !solved.contains(v) { solved.append(v) }
            if !solved.contains(m.n) && ok(m.n) { solved.append(m.n) }
        }
        out.drops = drops; drops = []
        if m.rocky { // a letter that has just been set for good leaves any square it was wrongly in
            var set0 = Set<Character>()
            for (v, c) in m.rows.prefix(m.n).enumerated() { for (j, x) in c.enumerated() where state.fixed.contains(m.root(v, j)) { set0.insert(x) } }
            for (v, c) in m.rows.prefix(m.n).enumerated() { for j in c.indices { let z = m.root(v, j); if let x = state.val[z], !state.fixed.contains(z), set0.contains(x) { state.val[z] = nil } } }
        }
        out.solvedWords = solved.sorted()
        // where the cursor goes next
        let t = m.rows[w], done = ok(w)
        if cog != nil {
            if lock(state.sel.w, state.sel.i) { state.sel = self.free(from: state.sel.w) }
            if !done && !free { state.message = .cogLetters(String(cog!)) }
        } else {
            var nx: Cell? = nil
            var k = 1
            while k < t.count && nx == nil { let j = (i + k) % t.count; if state.val[m.root(w, j)] == nil && !shut(w, j) { nx = Cell(w, j) }; k += 1 }
            state.sel = nx ?? (done ? self.free(from: w) : Cell(w, i))
            if nx == nil && !done {
                state.message = t.indices.contains(where: { m.cog[m.root(w, $0)] != nil && !lock(w, $0) }) ? .tryACog : .notQuite
            }
        }
        out.starLost = free && state.stars < old.state.stars
        if isSolved { state.won = true; out.won = true }
        return out
    }

    /// A hint: fills in one right square for good. The caller spends the hint.
    @discardableResult
    public mutating func hint() -> MoveOutcome? {
        guard !state.won else { return nil }
        func good(_ c: Cell) -> Bool { state.val[m.root(c.w, c.i)] == m.letter(c) }
        let c: Cell? = (state.cogAt.map { !good($0) } == true) ? state.cogAt : (!good(state.sel) ? state.sel : firstWrong(from: state.sel.w))
        guard let c else { return nil }
        return fill(c, free: true)
    }

    /// The right letter, and its stuck twin's.
    mutating func fill(_ c: Cell, free: Bool) -> MoveOutcome {
        let letter = m.letter(c)
        if let j = m.mate[c.id] { return set(c.w, c.i, letter, free: free, more: [(c.w, j, m.rows[c.w][j])]) }
        return set(c.w, c.i, letter, free: free)
    }

    /// A check marks every wrong letter so far. Returns how many roots are wrong. The caller spends the check.
    @discardableResult
    public mutating func check() -> Int {
        var bad = Set<Int>()
        for (w, t) in m.rows.enumerated() { for (i, c) in t.enumerated() { let r = m.root(w, i); if let v = state.val[r], v != c { bad.insert(r) } } }
        state.bad = bad
        state.message = bad.isEmpty ? .allGood : .lettersWrong(bad.count)
        return bad.count
    }

    /// Take back the last move.
    @discardableResult
    public mutating func undo() -> Bool {
        guard let h = state.hist.last else { state.message = .nothingToUndo; return false }
        state.val = h.val; state.fixed = h.fixed; state.sel = h.sel; state.early = h.early
        state.hist.removeLast(); state.bad = []; state.message = nil; state.cogAt = nil
        return true
    }

    /// The red x on a wrong letter was tapped: that letter goes, everywhere it is tied to. The other marks stay.
    @discardableResult
    public mutating func rub(_ c: Cell) -> Bool {
        let r = m.root(c.w, c.i)
        guard !state.won, state.bad.contains(r), state.val[r] != nil, m.cog[r] == nil, !shut(c.w, c.i), !lock(c.w, c.i) else { return false }
        var gone = [r]; if let twin = m.mate[c.w * 10 + c.i], !lock(c.w, twin) { gone.append(m.root(c.w, twin)) }
        snapshot(trim: false)
        for q in gone { state.val[q] = nil; state.bad.remove(q) }
        state.message = nil; state.cogAt = nil; state.sel = c
        return true
    }

    /// Backspace: clear the selected square, or the one before it.
    public mutating func back() {
        var (w, i) = (state.sel.w, state.sel.i)
        func stuck(_ j: Int) -> Bool { lock(w, j) || shut(w, j) || m.cog[m.root(w, j)] != nil }
        if state.val[m.root(w, i)] == nil || stuck(i) {
            var j = i - 1; while j >= 0 && stuck(j) { j -= 1 }
            if j < 0 { return }
            i = j
        }
        var val = state.val; val[m.root(w, i)] = nil
        if let twin = m.mate[w * 10 + i], !stuck(twin) { val[m.root(w, twin)] = nil }
        snapshot(trim: false)
        state.val = val; state.bad = []; state.message = nil; state.sel = Cell(w, i)
    }
}
