/// The clipboard's three goals for one day. Each pays the moment it is done, once a day (Kelly, Jan 1, 2027):
/// solve the daily puzzle (1 hint), finish three levels (1 check), solve a bonus word early (1 hint).
public struct DayGoals: Codable, Equatable, Sendable {
    public static let levelsNeeded = 3
    public var day: Int
    public var daily = false
    public var levels = 0
    public var early = false
    public init(day: Int, daily: Bool = false, levels: Int = 0, early: Bool = false) { self.day = day; self.daily = daily; self.levels = levels; self.early = early }
}

public extension Profile {
    /// The goals of a given day: a new day starts with a clean clipboard.
    func goals(on day: Int) -> DayGoals { goals.flatMap { $0.day == day ? $0 : nil } ?? DayGoals(day: day) }

    /// Done or not, in the clipboard's order.
    func goalsDone(on day: Int) -> [Bool] { let g = goals(on: day); return [g.daily || lastDaily == day, g.levels >= DayGoals.levelsNeeded, g.early] }

    internal mutating func noteGoal(day: Int, daily: Bool = false, level: Bool = false, early: Bool = false) {
        var g = goals(on: day)
        if daily && !g.daily { g.daily = true; hints += 1 }
        if level && g.levels < DayGoals.levelsNeeded { g.levels += 1; if g.levels == DayGoals.levelsNeeded { checks += 1 } }
        if early && !g.early { g.early = true; hints += 1 }
        goals = g
    }
}
