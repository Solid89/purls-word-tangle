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

/// Which kind of daily a day is: Worlds on even day numbers, Secret Messages on odd ones (Kelly, Dec 29).
public enum DailyMode: Equatable, Sendable {
    case worlds, messages
    public static func of(day n: Int) -> DailyMode { ((n % 2) + 2) % 2 == 0 ? .worlds : .messages }
}

/// The Secret Messages daily: one of the six messages of a world that are not on the path, picked by the day number, with a fresh
/// symbol key for that day (same words, new puzzle). Pays the normal daily and keeps the streak; never touches
/// the story message's own reward. Only worlds whose first story message has been read take part. Nobody who has not read one yet gets one, so those days fall back to Worlds.
public struct MessageDailyPlan: Equatable, Sendable {
    public let day: Int
    public let source: Int          // index of the message whose words are used

    public init?(day n: Int, profile p: Profile) {
        let read = (0..<Profile.messageCount).filter { p.messages[$0] > 0 }                 // only ones already read, so the story is never given away
        guard DailyMode.of(day: n) == .messages, !read.isEmpty else { return nil }
        day = n
        source = read[(((n - 1) / 2) % read.count + read.count) % read.count]
    }

    public func isDone(_ p: Profile) -> Bool { p.lastDaily == day }

    /// The message re-keyed for today: every letter gets a different icon, chosen by a shuffle seeded from the day.
    public func message(content: Content = .shared) -> Message {
        var m = content.messages[source]
        let pool = Array(Set(content.messages.flatMap { $0.symbols.values })).filter { $0 != "zigzag" }.sorted()     // never both lightning bolts on one page
        var rng = SplitMix(seed: UInt64(truncatingIfNeeded: day) &* 0x9E3779B97F4A7C15 ^ UInt64(source))
        var icons = pool
        for i in stride(from: icons.count - 1, to: 0, by: -1) { icons.swapAt(i, Int(rng.next() % UInt64(i + 1))) }
        let letters = m.symbols.keys.filter { $0.first?.isLetter == true }.sorted()
        var key: [String: String] = [:]
        for (i, l) in letters.enumerated() { key[l] = icons[i % icons.count] }
        for (k, _) in m.symbols where k.first?.isLetter != true {          // a worn digit shows its real letter's icon
            if case .object(let r)? = m.extra["r"], case .string(let real)? = r[k] { key[k] = key[real] }
        }
        m.symbols = key
        return m
    }

    public func puzzle(content: Content = .shared) -> SecretPuzzle { SecretPuzzle(message(content: content)) }
}

struct SplitMix {
    var s: UInt64
    init(seed: UInt64) { s = seed }
    mutating func next() -> UInt64 {
        s &+= 0x9E3779B97F4A7C15
        var z = s
        z = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9
        z = (z ^ (z >> 27)) &* 0x94D049BB133111EB
        return z ^ (z >> 31)
    }
}

public extension Profile {
    /// Finish a Secret Messages daily once the puzzle is won. The story message is not touched.
    @discardableResult
    mutating func finishMessageDaily(_ plan: MessageDailyPlan, puzzle: SecretPuzzle) -> DailyAward? {
        guard puzzle.state.won, !plan.isDone(self) else { return nil }
        return finishDaily(day: plan.day, early: 0)
    }
}
