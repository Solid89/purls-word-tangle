import Foundation

/// Everything that is saved for a player. Local-first; the app mirrors it to iCloud Key-Value.
/// One value type, versioned, and `sanitized()` so a damaged or hand-edited save can never crash the game
/// or unlock things it should not.
public struct Profile: Codable, Equatable, Sendable {
    public static let worlds = 7
    public static let pathLevels = 50         // levels in a world; the level page numbers them straight through, 1 to 300
    public static let levelsPerWorld = 50
    public static let released = 6            // the worlds that can be played; the seventh (Moonrock Mile) is "coming soon"
    public static let lastLevel = released * pathLevels
    /// How many levels a world has: the seventh still has its first 22.
    public static func levels(in w: Int) -> Int { w < released ? pathLevels : 22 }
    /// The number a level wears: 1 to 300, straight through the worlds.
    public static func number(world w: Int, level lv: Int) -> Int { w * pathLevels + lv + 1 }
    public static let messageCount = 70

    public var version = 2
    public var prog: [Int] = Array(repeating: 0, count: worlds)             // levels finished per world (0...50)
    public var rate: [[Int]] = Array(repeating: Array(repeating: 0, count: levelsPerWorld), count: worlds) // stars per level (0...4)
    public var rosette: [[Bool]] = Array(repeating: Array(repeating: false, count: levelsPerWorld), count: worlds)
    public var buttons = 0
    public var hints = 5
    public var checks = 3
    public var owned: [Int] = []                 // collectible indices (see collectibles.json)
    public var placed: [Int: Int] = [:]          // home slot -> collectible
    public var streak = 0
    public var best = 0
    public var lastDaily = 0                     // day number of the last daily solved
    public var solvedDays: [Int] = []
    public var spare = 1                         // spare yarn: saves one missed day
    public var savedDays: [Int] = []
    public var events: [String: Int] = [:]       // event key (e.g. "a2026") -> levels finished (0...5)
    public var messages: [Int] = Array(repeating: 0, count: messageCount)   // state per secret message
    public var ladderDay = 1                     // 1...7 on the daily bonus ladder
    public var ladderClaimed = false
    public var ladderOn = ""                     // date the bonus was claimed
    public var today = ""                        // last date the daily top-up ran
    public var settings = Settings()
    public var statsRecord: StatsRecord?         // lifetime counters and claimed achievements (nil until needed)
    public var store: StoreRecord?               // purchases (nil until the first one, so older saves still load)
    public var goals: DayGoals?                  // today's three clipboard goals (nil until one is started)
    public var stamp: Double?                    // when this copy was last saved (for iCloud merging; nil in older saves)

    public struct Settings: Codable, Equatable, Sendable {
        public var music = true
        public var sound = true
        public var reminders = false        // opt-in: nothing is asked or scheduled until the player turns it on
        public init() {}
    }

    public init() {}

    // MARK: progression

    /// A world opens when every level of the one before it is done. A world with progress of its own stays open.
    /// The world that is still to come never opens by playing.
    public func isOpen(world w: Int) -> Bool {
        guard (0..<Self.worlds).contains(w) else { return false }
        return w == 0 || prog[w] > 0 || (w < Self.released && prog[w - 1] >= Self.pathLevels)
    }

    /// Levels finished from the first one on, across the worlds: the number of the level to play now, counting from 0
    /// (300 when everything is done).
    public var currentLevel: Int {
        for w in 0..<Self.released where prog[w] < Self.pathLevels { return w * Self.pathLevels + prog[w] }
        return Self.lastLevel
    }

    /// Stars found on a world's levels.
    public func stars(world w: Int) -> Int { rate[w].prefix(Self.pathLevels).reduce(0, +) }
    public var totalStars: Int { (0..<Self.worlds).reduce(0) { $0 + stars(world: $1) } }
    public var totalRosettes: Int { rosette.joined().filter { $0 }.count }

    /// Can the player start this level now?
    public func canPlay(world w: Int, level lv: Int) -> Bool {
        guard isOpen(world: w), (0..<Self.levels(in: w)).contains(lv) else { return false }
        return lv <= prog[w]
    }

    /// The world is finished: all its levels done.
    public func isDressed(world w: Int) -> Bool { prog[w] >= Self.levels(in: w) }

    // MARK: spending

    public mutating func spend(buttons cost: Int) -> Bool {
        guard buttons >= cost else { return false }
        buttons -= cost; noteSpent(cost); return true
    }
    public mutating func useHint() -> Bool { guard hints > 0 else { return false }; hints -= 1; return true }
    public mutating func useCheck() -> Bool { guard checks > 0 else { return false }; checks -= 1; return true }

    // MARK: new day

    /// A new date readies the next day of the bonus ladder. Hints and checks are never refilled: they are earned or bought.
    public mutating func newDay(date: String) {
        if today != date { today = date }
        if ladderClaimed && !ladderOn.isEmpty && ladderOn != date { ladderClaimed = false; ladderDay = ladderDay % 7 + 1 }
    }

    // MARK: safety

    /// Clamp everything to what makes sense, wherever the data came from.
    public func sanitized(collectibleCount: Int = 43) -> Profile {
        var s = Profile()
        func int(_ x: Int, _ a: Int, _ b: Int) -> Int { min(max(x, a), b) }
        for w in 0..<Self.worlds {
            s.prog[w] = w < prog.count ? int(prog[w], 0, Self.levels(in: w)) : 0
            for j in 0..<Self.levelsPerWorld {
                if w < rate.count, j < rate[w].count { s.rate[w][j] = int(rate[w][j], 0, 4) }
                if j < s.prog[w] { s.rate[w][j] = max(s.rate[w][j], 1) }   // a finished level keeps its first star
                if w < rosette.count, j < rosette[w].count { s.rosette[w][j] = rosette[w][j] }
            }
        }
        s.buttons = int(buttons, 0, 1_000_000_000); s.hints = int(hints, 0, 999); s.checks = int(checks, 0, 999)
        var seen = Set<Int>()
        s.owned = owned.filter { (0..<collectibleCount).contains($0) && seen.insert($0).inserted }
        var used = Set<Int>()
        for (k, c) in placed where (0..<48).contains(k) && (k < Self.homeSpaces || (Self.moonlightSpaces.contains(k) && s.owned.contains(Self.moonlight))) && s.owned.contains(c) && used.insert(c).inserted { s.placed[k] = c }
        s.streak = int(streak, 0, 100_000); s.best = max(s.streak, int(best, 0, 100_000)); s.lastDaily = int(lastDaily, 0, 1_000_000)
        s.solvedDays = Array(solvedDays.suffix(21)); s.savedDays = Array(savedDays.suffix(21)); s.spare = int(spare, 0, 1)
        for (k, v) in events where k.count == 5 && (0...5).contains(v) { s.events[k] = v }
        for i in 0..<Self.messageCount where i < messages.count { s.messages[i] = int(messages[i], 0, 4) }
        s.ladderDay = int(ladderDay, 1, 7); s.ladderClaimed = ladderClaimed; s.ladderOn = ladderOn; s.today = today
        s.settings = settings
        if var g = goals { g.levels = int(g.levels, 0, DayGoals.levelsNeeded); g.paid = g.paid.map { Array(Set($0)).filter { (0...2).contains($0) }.sorted() }; s.goals = g }
        if let r = statsRecord {
            var st = StatsRecord()
            st.earned = max(0, min(r.earned, 1_000_000_000)); st.spent = max(0, min(r.spent, 1_000_000_000))
            st.dailies = max(0, min(r.dailies, 100_000)); st.unaided = max(0, min(r.unaided, 100_000))
            let known = Set(Achievements.all.map(\.id)); var seen = Set<String>()
            st.claimed = r.claimed.filter { known.contains($0) && seen.insert($0).inserted }
            st.seen = r.seen.filter { Seen.all.contains($0) }
            st.spring = r.spring.map { max(0, min($0, 1_000_000)) }; st.eventRosettes = r.eventRosettes.map { max(0, min($0, 1_000_000)) }
            let awards = known.union(RosetteAward.all.map(\.id)); st.on = r.on?.filter { awards.contains($0.key) && (0..<1_000_000).contains($0.value) }
            s.statsRecord = st
        }
        if let r = store {
            var rec = StoreRecord()
            let known = Set(StoreCatalog.all.flatMap(\.entitlements))
            rec.entitlements = r.entitlements.filter { known.contains($0) }
            rec.handled = Array(r.handled.suffix(200))
            s.store = rec
        }
        return s
    }
}
