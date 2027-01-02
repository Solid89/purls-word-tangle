import Foundation

/// The 29 achievements (17 main + 12 long-term goals), approved by Kelly Dec 27, 2026. Each pays ONE payout:
/// buttons, a hint, a check, or a collectible. A finished goal waits to be claimed; claiming pays once.
public struct Achievement: Equatable, Sendable, Identifiable {
    public enum Group: Sendable { case main, longTerm }
    public enum Payout: Equatable, Sendable { case buttons(Int), hints(Int), checks(Int), collectible(Int) }
    public enum Metric: Sendable {
        case levelsDone, rosettes, messagesRead, messagesInOneWorld, woollyHollowDone, worldsDone, stars, threeStarLevels
        case bestStreak, decorationsPlaced, decorationsOwned, collectedAllButUFO, unaided, eventsDone, seasonsDone
        case perfectWorlds, dailies, earned, spent
    }
    public let id: String
    public let title: String
    public let detail: String
    public let group: Group
    public let metric: Metric
    public let goal: Int
    public let payout: Payout
}

/// Tutorials and intros that are shown once. Each one can be skipped, and never comes back after it has been shown or skipped.
public enum Seen {
    public static let worldsTutorial = "tutorial-worlds"
    public static let envelopeIntro = "intro-envelope"
    public static let iconKeyTutorial = "tutorial-icon-key"
    /// The page that opens worlds 1 to 6 (the first world uses `worldsTutorial`).
    public static func world(_ w: Int) -> String { "tutorial-world-\(w)" }
    /// The page that explains what is different about a world's messages (the first world has the icon-key page).
    public static func message(_ w: Int) -> String { "tutorial-message-\(w)" }
    public static let all: Set<String> = Set([worldsTutorial, envelopeIntro, iconKeyTutorial] + (1...6).map(world) + (1...6).map(message))
}

/// Collectible numbers (see collectibles.json) used as payouts.
enum Prize {
    static let spool = 0, rocket = 12, teddy = 17, gramophone = 18, golden = 19, sunflower = 22, gumball = 30
    static let ufo = 34, snowman = 35, saturn = 13, castle = 38, trophy = 41, moonlight = 42
}

public enum Achievements {
    public static let consolation = 100     // buttons paid instead of a collectible the player already has

    public static let all: [Achievement] = {
        func a(_ id: String, _ title: String, _ detail: String, _ g: Achievement.Group, _ m: Achievement.Metric, _ goal: Int, _ p: Achievement.Payout) -> Achievement {
            .init(id: id, title: title, detail: detail, group: g, metric: m, goal: goal, payout: p)
        }
        return [
            a("first-stitch", "First Stitch", "Finish level 1", .main, .levelsDone, 1, .buttons(50)),
            a("bonus-first", "Bonus First", "Win your first rosette", .main, .rosettes, 1, .hints(1)),
            a("rosette-collector", "Rosette Collector", "Win 10 rosettes", .main, .rosettes, 10, .buttons(150)),
            a("rosette-royalty", "Rosette Royalty", "Win 50 rosettes", .main, .rosettes, 50, .collectible(Prize.teddy)),
            a("secret-keeper", "Secret Keeper", "Hang your first secret message", .main, .messagesRead, 1, .buttons(100)),
            a("full-wall", "Full Wall", "Hang all 10 messages in one world", .main, .messagesInOneWorld, 10, .collectible(Prize.spool)),
            a("every-message", "Every Message", "Hang all 60 messages", .main, .messagesRead, 60, .collectible(Prize.trophy)),
            a("woolly-hollow-done", "Woolly Hollow Done", "Finish Woolly Hollow", .main, .woollyHollowDone, 1, .buttons(200)),
            a("seven-worlds", "Six Worlds", "Finish every world", .main, .worldsDone, 6, .collectible(Prize.saturn)),
            a("star-stitcher", "Star Stitcher", "Earn 100 stars", .main, .stars, 100, .checks(2)),
            a("perfect-quilt", "Perfect Quilt", "Earn every star", .main, .threeStarLevels, 300, .buttons(500)),
            a("three-days", "Three Days Running", "Keep a 3-day streak", .main, .bestStreak, 3, .checks(1)),
            a("week-of-purl", "A Week of Purl", "Keep a 7-day streak", .main, .bestStreak, 7, .buttons(150)),
            a("home-sweet-home", "Home Sweet Home", "Place your first decoration", .main, .decorationsPlaced, 1, .buttons(50)),
            a("decorator", "Decorator", "Own 8 decorations", .main, .decorationsOwned, 8, .collectible(Prize.sunflower)),
            a("no-help-needed", "No Help Needed", "Finish 10 levels with no hints", .main, .unaided, 10, .hints(2)),
            a("winter-week", "Winter Week", "Finish a seasonal event", .main, .eventsDone, 1, .collectible(Prize.snowman)),
            // long-term goals
            a("hundred-rosettes", "Hundred Rosettes", "Win 100 rosettes", .longTerm, .rosettes, 100, .buttons(500)),
            a("every-rosette", "Every Rosette", "Win a rosette on every level", .longTerm, .rosettes, 300, .collectible(Prize.golden)),
            a("perfect-world", "Perfect World", "Every star and rosette in one world", .longTerm, .perfectWorlds, 1, .buttons(300)),
            a("perfect-everything", "Perfect Everything", "Every star and rosette in all 6 worlds", .longTerm, .perfectWorlds, 6, .collectible(Prize.rocket)),
            a("thirty-days", "Thirty Days Running", "Keep a 30-day streak", .longTerm, .bestStreak, 30, .hints(5)),
            a("hundred-dailies", "A Hundred Dailies", "Solve 100 daily puzzles", .longTerm, .dailies, 100, .buttons(500)),
            a("year-of-seasons", "A Year of Seasons", "Finish all 4 seasonal events", .longTerm, .seasonsDone, 4, .collectible(Prize.gramophone)),
            a("button-jar", "Button Jar", "Earn 10,000 buttons", .longTerm, .earned, 10_000, .buttons(500)),
            a("big-spender", "Big Spender", "Spend 5,000 buttons decorating", .longTerm, .spent, 5_000, .collectible(Prize.gumball)),
            a("full-house", "Full House", "Own every decoration", .longTerm, .decorationsOwned, 42, .buttons(500)),
            a("collector", "Collector", "Own every other collectible", .longTerm, .collectedAllButUFO, 42, .collectible(Prize.ufo)),
            a("unaided", "Unaided", "Finish 50 levels with no hints", .longTerm, .unaided, 50, .checks(5)),
        ]
    }()

    public static func find(_ id: String) -> Achievement? { all.first { $0.id == id } }
}

/// Counters that cannot be worked out from the rest of the save.
public struct StatsRecord: Codable, Equatable, Sendable {
    public var earned = 0          // buttons earned by playing (not bought)
    public var spent = 0           // buttons spent decorating
    public var dailies = 0         // daily puzzles solved
    public var unaided = 0         // levels first finished with no hints
    public var claimed: [String] = []
    public var seen: [String] = []      // tutorials and intros already shown (see `Seen`)
    public var spring: Int?             // rosettes won in March, April or May   (these three are nil in saves from before the awards folder)
    public var eventRosettes: Int?      // rosettes won in seasonal events
    public var on: [String: Int]?       // award -> the day number it was reached (0: reached before days were kept)
    public init() {}
}

/// Kelly's nine rosettes (Jan 1, 2027): collected, each with the day it was won. They pay nothing.
public struct RosetteAward: Equatable, Sendable, Identifiable {
    public enum Kind: Sendable { case any, flower, nature, night, spring, event }
    public let id: String, title: String, detail: String, kind: Kind, goal: Int
    public static let all: [RosetteAward] = [
        .init(id: "r1", title: "First Rosette", detail: "Earn your first rosette", kind: .any, goal: 1),
        .init(id: "r2", title: "Cozy Heart", detail: "Earn 5 rosettes", kind: .any, goal: 5),
        .init(id: "r3", title: "Spring Bloom", detail: "Earn 8 spring rosettes", kind: .spring, goal: 8),
        .init(id: "r4", title: "Petal Garland", detail: "Earn a flower rosette", kind: .flower, goal: 1),
        .init(id: "r5", title: "Star Bouquet", detail: "Earn 10 rosettes", kind: .any, goal: 10),
        .init(id: "r6", title: "Master Rosette", detail: "Collect 15 rosettes", kind: .any, goal: 15),
        .init(id: "r7", title: "Herb Garden", detail: "Earn 6 nature rosettes", kind: .nature, goal: 6),
        .init(id: "r8", title: "Night Bloom", detail: "Collect 5 night rosettes", kind: .night, goal: 5),
        .init(id: "r9", title: "Grand Garland", detail: "Collect all event rosettes", kind: .event, goal: 8),
    ]
}

public struct AchievementClaim: Equatable, Sendable {
    public var id: String
    public var payout: Achievement.Payout
    public var wasOwned: Bool      // a collectible the player already had: paid as buttons instead
}

public extension Profile {
    var stats: StatsRecord { get { statsRecord ?? StatsRecord() } set { statsRecord = newValue } }

    func progress(_ a: Achievement) -> Int {
        switch a.metric {
        case .levelsDone: return rate.joined().filter { $0 > 0 }.count
        case .rosettes: return totalRosettes
        case .messagesRead: return (0..<Self.worlds).map { storyRead(world: $0) }.reduce(0, +)
        case .messagesInOneWorld: return (0..<Self.worlds).map { storyRead(world: $0) }.max() ?? 0
        case .woollyHollowDone: return prog[0] >= Self.pathLevels ? 1 : 0
        case .worldsDone: return prog.prefix(Self.released).filter { $0 >= Self.pathLevels }.count
        case .stars: return (0..<Self.worlds).map { stars(world: $0) }.reduce(0, +)
        case .threeStarLevels: return (0..<Self.worlds).map { w in rate[w].prefix(Self.pathLevels).filter { $0 >= 3 }.count }.reduce(0, +)
        case .bestStreak: return best
        case .decorationsPlaced: return placed.count
        case .decorationsOwned: return owned.filter { $0 < 42 }.count
        case .collectedAllButUFO: return owned.filter { $0 != Prize.ufo }.count
        case .unaided: return stats.unaided
        case .eventsDone: return events.values.filter { $0 >= 5 }.count
        case .seasonsDone: return Set(events.filter { $0.value >= 5 }.keys.compactMap { $0.first }).count
        case .perfectWorlds:
            return (0..<Self.released).filter { w in rate[w].allSatisfy { $0 >= 3 } && rosette[w].allSatisfy { $0 } }.count
        case .dailies: return stats.dailies
        case .earned: return stats.earned
        case .spent: return stats.spent
        }
    }

    /// Flower rosettes are Clay Garden's, nature ones Timber Bay's and Clay Garden's, night ones Glimmer Glacier's (Moonrock Mile is still to come).
    func progress(_ r: RosetteAward) -> Int {
        func won(_ worlds: Int...) -> Int { worlds.map { w in rosette[w].filter { $0 }.count }.reduce(0, +) }
        switch r.kind {
        case .any: return totalRosettes
        case .flower: return won(3)
        case .nature: return won(1, 3)
        case .night: return won(4)
        case .spring: return stats.spring ?? 0
        case .event: return stats.eventRosettes ?? 0
        }
    }

    /// Writes down the day for every award reached since last time. The very first time, the ones already reached get no day.
    mutating func markAwards(today: Int = DayClock.dayNumber()) {
        let reached = Achievements.all.filter { isReached($0) }.map(\.id) + RosetteAward.all.filter { progress($0) >= $0.goal }.map(\.id)
        let known = stats.on, fresh = reached.filter { known?[$0] == nil }
        guard known == nil || !fresh.isEmpty else { return }
        var s = stats, on = known ?? [:]; for id in fresh { on[id] = known == nil ? 0 : today }
        s.on = on; stats = s
    }
    mutating func noteRosette(today: Int, event: Bool = false) {
        let month = Calendar(identifier: .gregorian).dateComponents(in: TimeZone(identifier: "UTC")!, from: Date(timeIntervalSince1970: Double(today) * 86400)).month ?? 1
        var s = stats
        if (3...5).contains(month) { s.spring = (s.spring ?? 0) + 1 }
        if event { s.eventRosettes = (s.eventRosettes ?? 0) + 1 }
        stats = s
    }

    func isReached(_ a: Achievement) -> Bool { progress(a) >= a.goal }
    func isClaimed(_ a: Achievement) -> Bool { stats.claimed.contains(a.id) }
    /// Reached and waiting to be claimed.
    var claimable: [Achievement] { Achievements.all.filter { isReached($0) && !isClaimed($0) } }

    /// Claim an achievement: pays its one payout, once.
    @discardableResult
    mutating func claim(_ id: String) -> AchievementClaim? {
        guard let a = Achievements.find(id), isReached(a), !isClaimed(a) else { return nil }
        var pay = a.payout, was = false
        switch a.payout {
        case .buttons(let n): buttons += n
        case .hints(let n): hints += n
        case .checks(let n): checks += n
        case .collectible(let c):
            if owned.contains(c) { was = true; pay = .buttons(Achievements.consolation); buttons += Achievements.consolation }
            else { owned.append(c) }
        }
        var s = stats; s.claimed.append(id); stats = s
        return AchievementClaim(id: id, payout: pay, wasOwned: was)
    }

    func hasSeen(_ id: String) -> Bool { stats.seen.contains(id) }
    mutating func markSeen(_ id: String) { guard Seen.all.contains(id), !hasSeen(id) else { return }; var s = stats; s.seen.append(id); stats = s }

    /// Counters, called from the moments they happen.
    mutating func noteEarned(_ n: Int) { var s = stats; s.earned += max(0, n); stats = s }
    mutating func noteSpent(_ n: Int) { var s = stats; s.spent += max(0, n); stats = s }
}
