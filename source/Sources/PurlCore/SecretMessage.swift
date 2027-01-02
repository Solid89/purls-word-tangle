import Foundation

/// One secret message (an icon-key cryptogram). Every symbol on the page stands for one letter, the same all the way
/// through. This is a port of the web build's rules, UI-free so it can be tested.
///
/// Every symbol shows from the start, in every world (Kelly, Jan 1). World 4 is read from right to left, world 6 hides the gaps between words.
public struct SecretMessage: Sendable {
    public struct Cell: Hashable, Sendable { public var c: Character; public var row: Int; public var word: Int }

    public let message: Message
    public let cells: [Cell]
    public let words: [String]

    public init(_ m: Message) {
        message = m
        var out: [Cell] = [], word = 0
        for (row, r) in m.rows.enumerated() {
            for c in r { if c == " " { word += 1 } else { out.append(Cell(c: c, row: row, word: word)) } }
            word += 1
        }
        cells = out
        words = m.rows.joined(separator: " ").split(separator: " ").map(String.init)
    }

    public var world: Int { message.world }
    /// The longest line, in squares (a space between words is as wide as a square).
    public var wide: Int { message.rows.map(\.count).max() ?? 1 }
    /// Where each square stands across the page, in squares from the middle. In the ice a line runs from right to left; on the moon
    /// the gap between two words opens only once one of them is solved.
    public func places(solved on: Set<Character>) -> [Double] {
        var out: [Double] = [], word = 0
        for r in message.rows {
            var u = 0.0, at: [Double] = []
            for c in r {
                if c != " " { at.append(u + 0.5); u += 1; continue }
                word += 1
                if world != 6 || words[word - 1].allSatisfy(on.contains) || words[word].allSatisfy(on.contains) { u += 1 }
            }
            word += 1
            out += at.map { world == 4 ? u / 2 - $0 : $0 - u / 2 }
        }
        return out
    }
    public func icon(_ c: Character) -> String? { message.symbols[String(c)] }
    public var given: [Character] { Array(message.given) }
}

public struct SecretState: Equatable, Sendable {
    public var val: [Character: Character] = [:]      // symbol -> letter guessed under it
    public var fixed: Set<Character> = []             // squares the player paid a hint for
    public var used = 0                                // hints used
    public var slip = false                            // a wrong or changed letter happened
    public var sel: Character = " "                    // selected symbol
    public var bad: Set<Character> = []               // marked wrong by a check
    public var history: [Snapshot] = []
    public var message: String? = nil
    public var won = false
    public struct Snapshot: Equatable, Sendable { var val: [Character: Character]; var fixed: Set<Character>; var sel: Character }
}

public enum SecretOutcome: Equatable, Sendable { case refused, put, finished }

public struct SecretPuzzle: Sendable {
    public let m: SecretMessage
    public private(set) var state = SecretState()

    public init(_ message: Message) {
        m = SecretMessage(message)
        for c in m.given { state.val[c] = c }
        state.sel = open().first ?? m.given.first ?? " "
        refreshSelection(after: nil)
    }

    // MARK: what is settled and still to do

    /// Squares that count as done: given, paid for, or part of a whole word that is right.
    public func locked() -> Set<Character> { Self.lock(m, state) }
    static func lock(_ m: SecretMessage, _ s: SecretState) -> Set<Character> {
        var on = s.fixed
        for c in m.given { on.insert(c) }
        var n = -1
        while n != on.count {
            n = on.count
            for w in m.words where w.allSatisfy({ on.contains($0) || s.val[$0] == $0 }) { for c in w { on.insert(c) } }
        }
        return on
    }

    /// Squares still to solve, in reading order.
    public func open() -> [Character] { openList(state) }
    private func openList(_ s: SecretState) -> [Character] {
        let on = Self.lock(m, s)
        return m.cells.map(\.c).filter { !on.contains($0) }
    }

    public func value(_ c: Character) -> Character? { state.val[c] }

    // MARK: moves

    /// Put a letter under the selected symbol (and so under every square with that symbol). `free` = a hint.
    @discardableResult
    public mutating func put(_ ch: Character, free: Bool = false) -> SecretOutcome {
        guard !state.won else { return .refused }
        let sel = state.sel, on = locked()
        if on.contains(sel) || (on.contains(ch) && !free) || (state.val[sel] == ch && !free) { return .refused }
        var val = state.val
        let slip = state.slip || (val[sel] != nil && !free)
        for k in Array(val.keys) where val[k] == ch { val[k] = nil }
        val[sel] = ch
        var q = state
        q.val = val; q.slip = slip; q.bad = []; q.message = nil
        if free { q.fixed.insert(sel); q.used += 1 }
        q.history = Array(state.history.suffix(60)) + [.init(val: state.val, fixed: state.fixed, sel: sel)]
        state = q
        refreshSelection(after: sel)
        if open().isEmpty { state.won = true; return .finished }
        return .put
    }

    /// Move to the next square still to solve, going round from where we were.
    private mutating func refreshSelection(after from: Character?) {
        let left = open()
        if left.isEmpty { return }
        let order = m.cells.map(\.c)
        let start = from.flatMap { order.firstIndex(of: $0) } ?? 0
        let ring = (Array(order[start...]) + Array(order[..<start])).filter { left.contains($0) }
        if from == nil {
            // start on the first empty square in reading order (the first letter of the sentence still to solve)
            state.sel = left.first { state.val[$0] == nil } ?? left[0]
        } else {
            state.sel = ring.first { state.val[$0] == nil } ?? (left.contains(state.sel) ? state.sel : (ring.first ?? state.sel))
        }
    }

    public mutating func select(_ c: Character) {
        guard !state.won, open().contains(c) else { return }
        state.sel = c
    }

    public mutating func erase() {
        let sel = state.sel
        guard !state.won, state.val[sel] != nil, !locked().contains(sel) else { return }
        var val = state.val; val[sel] = nil
        state.history.append(.init(val: state.val, fixed: state.fixed, sel: sel))
        state.val = val; state.bad = []; state.message = nil
    }

    @discardableResult
    public mutating func undo() -> Bool {
        guard let h = state.history.last, !state.won else { state.message = state.won ? nil : "Nothing to undo"; return false }
        state.val = h.val; state.fixed = h.fixed; state.sel = h.sel
        state.history.removeLast(); state.bad = []; state.message = nil
        return true
    }

    /// Mark every wrong letter; returns how many.
    @discardableResult
    public mutating func check() -> Int {
        var bad = Set<Character>()
        for (k, x) in state.val where k != x { bad.insert(k) }
        state.bad = bad
        state.slip = state.slip || !bad.isEmpty
        state.message = bad.isEmpty ? "All good so far" : (bad.count > 1 ? "\(bad.count) letters are wrong" : "1 letter is wrong")
        return bad.count
    }

    /// Reveal one right letter (the caller takes a hint from the profile). Returns false when there is nothing to reveal.
    @discardableResult
    public mutating func hint() -> Bool {
        let left = open()
        guard let c = left.contains(state.sel) && state.val[state.sel] != state.sel ? state.sel : left.first(where: { state.val[$0] != $0 }) else { return false }
        state.sel = c
        return put(c, free: true) != .refused
    }

    /// Stars on the finished message: 3 minus hints used (at least 1), +1 for a clean read.
    public var shone: Int { max(1, 3 - state.used) + (state.used == 0 && !state.slip ? 1 : 0) }
}
