import Foundation

/// One play of one level: the puzzle plus the rules that tie it to the player's profile
/// (hints and checks come out of the profile; finishing pays out exactly once).
public struct LevelSession {
    public let world: Int
    public let level: Int
    public private(set) var puzzle: Puzzle
    public private(set) var award: LevelAward?
    public private(set) var lastOutcome: MoveOutcome?
    public private(set) var dailyAward: DailyAward?
    /// Set for a daily: the day number. Its payout is the daily's, not a level's.
    public let day: Int?
    public private(set) var eventAward: EventAward?
    let event: (plan: EventPlan, index: Int)?

    public enum Help: Equatable { case used, needsMore, notAvailable }

    /// Nil when the level is locked (its world is closed, the level is ahead of the player, or stars are short).
    public init?(profile: Profile, world: Int, level: Int, content: Content = .shared) {
        guard profile.canPlay(world: world, level: level) else { return nil }
        self.world = world; self.level = level; self.day = nil; self.event = nil
        puzzle = Puzzle(level: content.level(world: world, index: level), world: content.worlds[world].id)
    }

    init(dailyPuzzle: Puzzle, day: Int, world: Int) {
        self.world = world; self.level = -1; self.day = day; self.event = nil; puzzle = dailyPuzzle
    }

    init(eventPuzzle: Puzzle, plan: EventPlan, index: Int) {
        world = plan.event.world; level = -2; day = nil; event = (plan, index); puzzle = eventPuzzle
    }

    public var isWon: Bool { puzzle.state.won }
    public var model: PuzzleModel { puzzle.model }

    /// Pay out the first time the puzzle is won, and only then.
    private mutating func settle(_ profile: inout Profile) {
        guard puzzle.state.won, award == nil, dailyAward == nil, eventAward == nil else { return }
        if let event { eventAward = profile.finishEvent(key: event.plan.key, index: event.index, collectible: event.plan.event.prize, puzzle: puzzle.state) }
        else if let day { dailyAward = profile.finishDaily(day: day, puzzle: puzzle.state) }
        else { award = profile.finishLevel(world: world, level: level, puzzle: puzzle.state) }
    }

    private mutating func apply(_ out: MoveOutcome?, _ profile: inout Profile) {
        if let out { lastOutcome = out }
        settle(&profile)
    }

    public mutating func type(_ ch: Character, profile: inout Profile) { apply(puzzle.put(ch), &profile) }
    public mutating func tap(_ c: Cell, profile: inout Profile) {
        let before = puzzle.state
        if puzzle.tap(c) == .turned { lastOutcome = nil }
        if puzzle.state != before { settle(&profile) }
    }
    public mutating func stick(_ pair: String, profile: inout Profile) { apply(puzzle.stick(pair), &profile) }
    public mutating func back() { puzzle.back() }
    public mutating func undo() { puzzle.undo() }
    public mutating func rub(_ c: Cell) { puzzle.rub(c) }

    /// Use a hint: needs one in the profile. `.needsMore` means show the out-of-hints popup.
    @discardableResult
    public mutating func hint(profile: inout Profile) -> Help {
        guard !puzzle.state.won else { return .notAvailable }
        guard profile.hints > 0 else { return .needsMore }
        guard let out = puzzle.hint() else { return .notAvailable }
        profile.hints -= 1
        apply(out, &profile)
        return .used
    }

    /// Use a check: marks every wrong letter. Needs one in the profile.
    @discardableResult
    public mutating func check(profile: inout Profile) -> Help {
        guard !puzzle.state.won else { return .notAvailable }
        guard profile.checks > 0 else { return .needsMore }
        profile.checks -= 1
        puzzle.check()
        return .used
    }

    /// Where the player goes after winning: the next level on the path, or the map when the path is done.
    public func nextLevel(profile: Profile) -> Int? {
        guard day == nil, event == nil else { return nil }
        let n = level + 1
        return profile.canPlay(world: world, level: n) ? n : nil
    }

    /// Letters the on-screen keyboard should offer (Moonrock Mile only floats certain letters).
    public func keyboardLetters() -> [Character] {
        guard model.rocky, puzzle.state.sel.w != model.n else { return Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ") }
        return puzzle.rocks()
    }
}
