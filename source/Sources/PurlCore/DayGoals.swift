/// The clipboard's three goals for one day. Each pays once a day, when its Claim button is tapped (Kelly, Jan 1, 2027):
/// solve the daily puzzle (1 hint), finish three levels (1 check), solve a bonus word early (1 hint).
public struct DayGoals: Codable, Equatable, Sendable {
    public static let levelsNeeded = 3
    public var day: Int
    public var daily = false
    public var levels = 0
    public var early = false
    /// The goals already claimed. Missing in saves from before the Claim button, when a finished goal had paid at once.
    public var paid: [Int]?
    public init(day: Int, daily: Bool = false, levels: Int = 0, early: Bool = false, paid: [Int] = []) {
        self.day = day; self.daily = daily; self.levels = levels; self.early = early; self.paid = paid
    }
    /// Done or not, in the clipboard's order.
    public var done: [Bool] { [daily, levels >= Self.levelsNeeded, early] }
    public var claimed: [Int] { paid ?? done.indices.filter { done[$0] } }
    /// Finished and waiting to be claimed.
    public var ready: [Int] { done.indices.filter { done[$0] && !claimed.contains($0) } }
    /// The same work done, whatever has been claimed.
    public func sameWork(as o: DayGoals) -> Bool { day == o.day && done == o.done && levels == o.levels }
}

public extension Profile {
    /// The goals of a given day: a new day starts with a clean clipboard.
    func goals(on day: Int) -> DayGoals { goals.flatMap { $0.day == day ? $0 : nil } ?? DayGoals(day: day) }

    /// Done or not, in the clipboard's order.
    func goalsDone(on day: Int) -> [Bool] { var d = goals(on: day).done; d[0] = d[0] || lastDaily == day; return d }

    /// Take a finished goal's prize: a check for the three levels, a hint for the others.
    @discardableResult
    mutating func claimGoal(_ i: Int, day: Int) -> Bool {
        var g = goals(on: day)
        guard g.ready.contains(i) else { return false }
        g.paid = g.claimed + [i]; goals = g
        if i == 1 { checks += 1 } else { hints += 1 }
        return true
    }

    /// A new day: a prize that was never claimed is added by itself, then the clipboard is clean.
    mutating func settleGoals(today: Int) {
        guard let g = goals, g.day != today else { return }
        for i in g.ready { claimGoal(i, day: g.day) }
        goals = nil
    }

    internal mutating func noteGoal(day: Int, daily: Bool = false, level: Bool = false, early: Bool = false) {
        settleGoals(today: day)
        var g = goals(on: day); g.paid = g.claimed
        if daily { g.daily = true }
        if level && g.levels < DayGoals.levelsNeeded { g.levels += 1 }
        if early { g.early = true }
        goals = g
    }
}
