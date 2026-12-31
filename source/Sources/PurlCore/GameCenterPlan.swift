import Foundation

/// What the game reports to Game Center. Game Center **mirrors** the in-game achievements (they stay as designed) and
/// ranks three leaderboards. IDs here must match what is created in App Store Connect (listed in ALFRED-HANDOFF.md).
public enum GameCenterPlan {
    public static let prefix = "com.gettribune.purl"
    public static func achievementID(_ id: String) -> String { "\(prefix).ach.\(id)" }

    public enum Board: String, CaseIterable, Sendable {
        case totalStars = "totalstars", bestStreak = "beststreak", levelsCompleted = "levels"
        public var id: String { "\(GameCenterPlan.prefix).lb.\(rawValue)" }
        public var title: String {
            switch self { case .totalStars: "Total stars"; case .bestStreak: "Longest daily streak"; case .levelsCompleted: "Levels completed" }
        }
    }

    public struct Report: Equatable, Sendable {
        public var achievements: [String: Double] = [:]     // Game Center achievement ID -> percent complete (0...100)
        public var scores: [Board: Int] = [:]
        public init() {}

        /// Only what is new or higher than `old`, so nothing is sent twice and nothing is ever lowered.
        public func changes(since old: Report?) -> Report {
            var out = Report()
            for (k, v) in achievements where v > (old?.achievements[k] ?? 0) { out.achievements[k] = v }
            for (k, v) in scores where v > (old?.scores[k] ?? 0) { out.scores[k] = v }
            return out
        }
        public var isEmpty: Bool { achievements.isEmpty && scores.isEmpty }
    }

    /// The full report for a save. An achievement counts as soon as it is *reached* (not when its prize is claimed).
    public static func report(for p: Profile) -> Report {
        var r = Report()
        for a in Achievements.all {
            r.achievements[achievementID(a.id)] = min(100, Double(p.progress(a)) * 100 / Double(max(1, a.goal)))
        }
        r.scores[.totalStars] = p.totalStars
        r.scores[.bestStreak] = p.best
        r.scores[.levelsCompleted] = p.rate.joined().filter { $0 > 0 }.count
        return r
    }
}
