import Foundation

/// When everything moves after one letter goes in, in seconds from the tap. The screen only draws it. The timings are the ones
/// Kelly liked in the first web build: a letter runs along its ropes, a finished word dances square by square, its ropes are dyed,
/// and its star letters fly to the bonus word.
public struct Choreography: Equatable, Sendable {
    public struct Dye: Equatable, Sendable { public var at: Double; public var back: Bool }      // back: from the lower (or right) square
    public struct Flight: Equatable, Sendable { public var from: Cell, to: Cell; public var at: Double }

    public static let hop = 0.55, beat = 0.07, dance = 0.85, flight = 0.75
    public var lands: [Cell: Double] = [:]      // a letter arrives in this square
    public var words: [Int: Double] = [:]       // this word starts its dance
    public var pales: [Cell: Double] = [:]      // a typed letter is settled: its frame turns cream
    public var dyes: [Int: Dye] = [:]           // rope number: its colour starts to run
    public var flights: [Flight] = []
    public init() {}

    /// The moment the last movement is over.
    public var length: Double {
        var t = 0.0
        for v in lands.values { t = max(t, v + 0.42) }
        for v in words.values { t = max(t, v + 9 * Self.beat + Self.dance) }
        for v in dyes.values { t = max(t, v.at + Self.hop) }
        for v in pales.values { t = max(t, v + 0.2) }
        return t
    }

    /// A rope keeps its plain colour until its letter is given, or one of its words is finished and right.
    public static func isDyed(_ p: Puzzle, _ k: Link) -> Bool { p.state.won || p.lock(k.w, k.i) }

    static func ends(_ k: Link) -> (Cell, Cell) { (Cell(k.w, k.i), k.side ? Cell(k.w, k.j) : Cell(k.w + 1, k.j)) }

    /// What to play when `old` became `new`. An undo or an erased letter plays nothing.
    public static func plan(from old: Puzzle, to new: Puzzle) -> Choreography {
        var c = Choreography(); let m = new.model
        func seen(_ p: Puzzle, _ x: Cell) -> Character? { p.shut(x.w, x.i) ? nil : p.value(x.w, x.i) }
        let all = m.rows.indices.flatMap { w in m.rows[w].indices.map { Cell(w, $0) } }
        var fresh = all.filter { seen(new, $0) != nil && seen(new, $0) != seen(old, $0) }
        let typed = old.state.sel, start = fresh.contains(typed) ? typed : fresh.first { $0.w < m.n }
        func spread(from first: Cell, at t0: Double) {                                  // the letter runs along its ropes, one hop at a time
            let turns = m.cog[m.root(first.w, first.i)] != nil                          // joined cogs turn together
            if turns { for x in fresh where m.root(x.w, x.i) == m.root(first.w, first.i) { c.lands[x] = t0 }; return }
            var queue = [first]; var at = [first: t0]
            while !queue.isEmpty {
                let x = queue.removeFirst()
                for k in m.links { let (a, b) = ends(k); guard let y = a == x ? b : b == x ? a : nil, at[y] == nil else { continue }; at[y] = at[x]! + hop; queue.append(y) }
            }
            for x in fresh where c.lands[x] == nil { if let t = at[x] { c.lands[x] = t } }
        }
        if let start {
            spread(from: start, at: 0)
            if let j = m.mate[start.w * 10 + start.i], fresh.contains(Cell(start.w, j)) { spread(from: Cell(start.w, j), at: 0) }      // a stuck pair goes in together
        }
        fresh.removeAll { c.lands[$0] != nil }
        var done = m.rows.indices.filter { new.ok($0) && !old.ok($0) }
        func light(_ gap: Double, _ from: Double) {
            for w in done where !fresh.contains(where: { $0.w == w }) { c.words[w] = gap + max(from, m.rows[w].indices.compactMap { c.lands[Cell(w, $0)] }.max() ?? 0) }
            done.removeAll { c.words[$0] != nil }
        }
        light(0.35, 0)
        var n = 0                                                                        // star letters fly down into the bonus word
        for x in fresh where x.w == m.n {
            guard let w = c.words.keys.filter({ $0 < m.n && m.rows[$0].contains(m.letter(x)) }).min(), let i = m.rows[w].firstIndex(of: m.letter(x)) else { continue }
            let t = c.words[w]! + 0.7 + Double(n) * 0.22; n += 1
            c.flights.append(Flight(from: Cell(w, i), to: x, at: t)); c.lands[x] = t + flight
        }
        fresh.removeAll { c.lands[$0] != nil }
        if done.contains(m.n), !fresh.contains(where: { $0.w == m.n }) { light(0.15, 0) }
        var k = 0                                                                        // the solved bonus word fills in its letters above
        let base = c.words[m.n].map { $0 + 0.75 } ?? (c.words.values.max() ?? 0) + 0.6
        while let x = fresh.first { spread(from: x, at: base + Double(k) * 0.32); if c.lands[x] == nil { c.lands[x] = base }; fresh.removeAll { c.lands[$0] != nil }; k += 1 }
        light(0.4, c.words[m.n] ?? 0)

        for x in all where new.lock(x.w, x.i) && !old.lock(x.w, x.i) && c.lands[x] == nil && !new.ok(x.w) { c.pales[x] = c.words.values.min() ?? 0 }
        // the dye: it goes with the letter that was typed, or runs out from the word that was finished
        let wet = m.links.indices.filter { isDyed(new, m.links[$0]) && !isDyed(old, m.links[$0]) }
        var at: [Cell: Double] = [:]
        for (w, t) in c.words { for i in m.rows[w].indices { at[Cell(w, i)] = max(t, c.lands[Cell(w, i)] ?? 0) } }
        if let start, new.lock(start.w, start.i) { at[start] = 0 }
        for x in all where new.state.fixed.contains(m.root(x.w, x.i)) { if let t = c.lands[x] { at[x] = min(at[x] ?? t, t) } }
        var left = Set(wet)
        while !left.isEmpty {
            var best: (Int, Dye, Cell)?
            for q in left { let (a, b) = ends(m.links[q]); for (x, y, back) in [(a, b, false), (b, a, true)] { if let t = at[x], t < (best?.1.at ?? .infinity) { best = (q, Dye(at: t, back: back), y) } } }
            guard let (q, d, y) = best else { for q in left { c.dyes[q] = Dye(at: 0, back: false) }; break }
            left.remove(q); c.dyes[q] = d; at[y] = min(at[y] ?? .infinity, d.at + hop)
        }
        return c
    }
}

/// The same movements for a secret message: the letter lands under one symbol after another, a finished word dances once its last
/// letter is in, and what was covered opens. Seconds from the tap; the squares are flat cell numbers.
public struct SecretChoreography: Equatable, Sendable {
    public static let hop = 0.25
    public var lands: [Int: Double] = [:], words: [Int: Double] = [:], opens: [Int: Double] = [:]
    public var length: Double {
        var t = 0.0
        for v in lands.values { t = max(t, v + 0.42) }
        for v in words.values { t = max(t, v + 12 * Choreography.beat + Choreography.dance) }
        for v in opens.values { t = max(t, v + 0.5) }
        return t
    }

    public static func plan(from old: SecretPuzzle, to new: SecretPuzzle) -> SecretChoreography {
        var c = SecretChoreography(); let cells = new.m.cells, was = old.locked(), now = new.locked(), shutWas = old.shut(), shutNow = new.shut()
        var n = 0
        for (k, x) in cells.enumerated() where !shutWas.contains(k) && !shutNow.contains(k) {
            if let v = new.value(x.c), v != old.value(x.c) { c.lands[k] = Double(n) * hop; n += 1 }
        }
        let fresh = Set(cells.map(\.word)).filter { w in
            let own = cells.filter { $0.word == w }
            return own.allSatisfy { now.contains($0.c) } && own.contains { !was.contains($0.c) }
        }
        func last(_ w: Int) -> Double { cells.indices.filter { cells[$0].word == w }.compactMap { c.lands[$0] }.max() ?? 0 }
        let first = fresh.map { last($0) + 0.85 }.min() ?? 0.35
        for k in shutWas.subtracting(shutNow) { c.opens[k] = first; if new.value(cells[k].c) != nil { c.lands[k] = first + 0.3 } }
        for w in fresh { c.words[w] = last(w) + 0.35 }
        return c
    }
}

/// How one square moves: shifted by a part of its own size, turned, and stretched.
public struct TilePose: Equatable, Sendable {
    public var x = 0.0, y = 0.0, turn = 0.0, sx = 1.0, sy = 1.0, alpha = 1.0
    public static let rest = TilePose()
    public init(x: Double = 0, y: Double = 0, turn: Double = 0, sx: Double = 1, sy: Double = 1, alpha: Double = 1) { self.x = x; self.y = y; self.turn = turn; self.sx = sx; self.sy = sy; self.alpha = alpha }

    static func run(_ keys: [(Double, TilePose)], _ u: Double, smooth: Bool = true) -> TilePose {
        guard u > 0 else { return keys[0].1 }; guard u < 1, let n = keys.firstIndex(where: { $0.0 >= u }), n > 0 else { return keys.last!.1 }
        let (a, p) = keys[n - 1], (b, q) = keys[n]; var s = (u - a) / (b - a); if smooth { s = s * s * (3 - 2 * s) }
        func mix(_ k: KeyPath<TilePose, Double>) -> Double { p[keyPath: k] + (q[keyPath: k] - p[keyPath: k]) * s }
        return TilePose(x: mix(\.x), y: mix(\.y), turn: mix(\.turn), sx: mix(\.sx), sy: mix(\.sy), alpha: mix(\.alpha))
    }
    /// The level opens with every square in place at its full size; then the ropes run down, row by row. When the rope from row `w` starts.
    public static func ropeDelay(row w: Int) -> Double { 0.45 + Double(w) * 0.11 }
    /// A letter lands in its square: small, then a little too big, then right.
    public static func landing(_ t: Double) -> TilePose { run([(0, TilePose(sx: 0.4, sy: 0.4, alpha: 0)), (0.3, TilePose(sx: 0.77, sy: 0.77)), (0.6, TilePose(sx: 1.14, sy: 1.14)), (1, .rest)], t / 0.42) }
    /// A finished word's dance. Every world has its own.
    public static func dancing(_ world: String, _ t: Double) -> TilePose {
        let u = t / Choreography.dance; guard u > 0, u < 1 else { return .rest }
        typealias P = TilePose
        switch world {
        case "wood": return run([(0, .rest), (0.35, P(y: -0.46, turn: -16, sx: 1.12, sy: 1.12)), (0.62, P(y: 0.08, sx: 1.14, sy: 0.82)), (0.8, P(y: -0.12, turn: 5)), (1, .rest)], u)
        case "candy": return run([(0, .rest), (0.2, P(sx: 1.32, sy: 0.7)), (0.4, P(y: -0.2, sx: 0.76, sy: 1.3)), (0.6, P(sx: 1.16, sy: 0.88)), (0.8, P(sx: 0.95, sy: 1.06)), (1, .rest)], u)
        case "clay": return run([(0, .rest), (0.25, P(y: 0.08, sx: 0.78, sy: 0.78)), (0.55, P(y: -0.28, turn: 9, sx: 1.2, sy: 1.2)), (0.78, P(turn: -5, sx: 1.02, sy: 1.02)), (1, .rest)], u)
        case "ice": return run([(0, .rest), (0.12, P(x: -0.06)), (0.24, P(x: 0.06)), (0.36, P(x: -0.04)), (0.6, P(y: -0.38, sx: 1.16, sy: 1.16)), (0.8, P(y: 0.04, sx: 1.06, sy: 0.92)), (1, .rest)], u)
        case "brass": return run([(0, .rest), (0.18, P(turn: 90, sx: 1.06, sy: 1.06)), (0.25, P(turn: 90, sx: 1.06, sy: 1.06)), (0.43, P(turn: 180, sx: 1.06, sy: 1.06)), (0.5, P(turn: 180, sx: 1.06, sy: 1.06)), (0.68, P(turn: 270, sx: 1.06, sy: 1.06)), (0.75, P(turn: 270, sx: 1.06, sy: 1.06)), (1, P(turn: 360))], u)
        case "moon": return run([(0, .rest), (0.4, P(y: -0.54, turn: 120, sx: 1.1, sy: 1.1)), (0.7, P(y: -0.38, turn: 280, sx: 1.1, sy: 1.1)), (1, P(turn: 360))], u)
        default: return run([(0, .rest), (0.25, P(y: -0.46, turn: -14, sx: 1.08, sy: 1.08)), (0.55, P(sx: 1.16, sy: 0.82)), (0.75, P(y: -0.15, turn: 6)), (1, .rest)], u)
        }
    }
}
