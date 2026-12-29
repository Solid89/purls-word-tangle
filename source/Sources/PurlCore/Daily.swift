import Foundation

/// Today's Worlds puzzle, picked the way the web build does it: each weekday belongs to one world (Monday is
/// Woolly Hollow ... Sunday is Moonrock Mile) and the puzzle is the next one of twelve in that world's list.
/// A world the player has not opened yet lends its words to a world that is open, played plain ("away").
public struct DailyPlan: Equatable, Sendable {
    public let day: Int
    public let ownerWorld: Int     // whose words they are
    public let playedIn: Int       // the open world that hosts them
    public let slot: Int           // 0...11
    public var away: Bool { ownerWorld != playedIn }

    public init(day n: Int, profile p: Profile) {
        day = n
        ownerWorld = DayClock.world(forDay: n)
        let open = [0, 1, 2, 4].filter { p.isOpen(world: $0) }
        playedIn = p.isOpen(world: ownerWorld) ? ownerWorld : (open.isEmpty ? 0 : open[((n % open.count) + open.count) % open.count])
        slot = (((n + 3) / 7) % 12 + 12) % 12
    }

    public func level(content: Content = .shared) -> Level {
        content.daily[content.worlds[ownerWorld].id]![slot]
    }

    public func puzzle(content: Content = .shared) -> Puzzle {
        Puzzle(level: level(content: content), world: content.worlds[playedIn].id, away: away)
    }

    public func isDone(_ p: Profile) -> Bool { p.lastDaily == day }
}

public extension LevelSession {
    /// Start today's daily. Nil if it was already finished today (it can be replayed from the level path, not for pay).
    init?(daily plan: DailyPlan, profile: Profile, content: Content = .shared) {
        guard !plan.isDone(profile) else { return nil }
        self.init(dailyPuzzle: plan.puzzle(content: content), day: plan.day, world: plan.playedIn)
    }
}
