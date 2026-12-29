import Foundation

/// A joined line of yarn between two squares holding the same letter.
public struct Link: Hashable, Sendable {
    public var w: Int       // the upper word
    public var i: Int       // letter in the upper word
    public var j: Int       // letter in the word below (or the next letter along, for `side` links)
    public var side: Bool   // the same letter twice in a row inside one word
    var a: Int
    var b: Int
}

/// The fixed shape of one puzzle: its rows, the yarn joins, and the world's special squares.
/// Matching letters in neighbouring rows are ALWAYS joined; joined squares share one value.
public struct PuzzleModel: Sendable {
    public let level: Level
    public let world: String
    public let rows: [[Character]]       // main words then the bonus word
    public let n: Int                    // number of main words; the bonus row is index n
    public let links: [Link]
    public let cog: [Int: [Character]]   // by root square
    public let mate: [Int: Int]          // Sugar Cliffs: stuck-pair partner letter index
    public let ice: Set<Int>
    public let seeds: Bool               // Clay Garden words sprout one at a time
    public let rocky: Bool               // Moonrock Mile: letters float as rocks
    let rootOf: [Int: Int]
    /// Joined colour group for each root that has a link (stable, for yarn colours).
    public let hue: [Int: Int]

    /// - Parameters:
    ///   - away: a daily or event puzzle played away from its own world: no world twists.
    public init(level: Level, world: String, away: Bool = false) {
        self.level = level
        self.world = world
        let ws = level.rows.map { Array($0) }
        rows = ws
        n = level.words.count
        precondition(ws.allSatisfy { $0.count <= 9 }, "a word is longer than nine letters")

        var up: [Int: Int] = [:]
        for (w, t) in ws.enumerated() { for i in t.indices { up[w * 10 + i] = w * 10 + i } }
        func find(_ x: Int) -> Int { var a = x; while up[a]! != a { a = up[a]! }; return a }
        var links: [Link] = []
        for w in 0..<(n - 1) {
            for (i, a) in ws[w].enumerated() { for (j, b) in ws[w + 1].enumerated() where a == b {
                links.append(Link(w: w, i: i, j: j, side: false, a: w * 10 + i, b: (w + 1) * 10 + j))
                up[find((w + 1) * 10 + j)] = find(w * 10 + i)
            } }
        }
        for (w, t) in ws.enumerated() { for i in t.indices where i > 0 && t[i - 1] == t[i] {
            links.append(Link(w: w, i: i - 1, j: i, side: true, a: w * 10 + i - 1, b: w * 10 + i))
            up[find(w * 10 + i)] = find(w * 10 + i - 1)
        } }
        var roots: [Int: Int] = [:]
        for k in up.keys { roots[k] = find(k) }
        rootOf = roots
        self.links = links
        var hue: [Int: Int] = [:]; var c = 0
        for k in links where hue[roots[k.a]!] == nil { hue[roots[k.a]!] = c; c += 1 }
        self.hue = hue
        var cog: [Int: [Character]] = [:]
        for s in level.cogs ?? [] { cog[roots[s.w * 10 + s.i]!] = Array(s.letters) }
        self.cog = cog
        var mate: [Int: Int] = [:]
        for p in level.pairs ?? [] { mate[p.id] = p.i + 1; mate[p.w * 10 + p.i + 1] = p.i }
        self.mate = mate
        ice = Set((level.ice ?? []).map { $0.id })
        seeds = !away && (world == "clay" || level.seeds == true)
        rocky = !away && world == "moon"
    }

    public func root(_ w: Int, _ i: Int) -> Int { rootOf[w * 10 + i]! }
    public func letter(_ w: Int, _ i: Int) -> Character { rows[w][i] }
    public func letter(_ c: Cell) -> Character { rows[c.w][c.i] }
    /// All squares that share a root (one joined thread of yarn).
    public func cells(ofRoot r: Int) -> [Cell] {
        var out: [Cell] = []
        for (w, t) in rows.enumerated() { for i in t.indices where root(w, i) == r { out.append(Cell(w, i)) } }
        return out
    }
}
