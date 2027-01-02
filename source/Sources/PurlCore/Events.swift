import Foundation

/// The four seasonal events (Kelly, Dec 29): Winter Week, Spring Stitch, Summer Fair, Autumn Harvest.
/// Five levels each, open only inside their dates, a collectible prize for finishing all five. Sweetheart and
/// Spooky weeks and the web's weekend puzzles are not in v1.
public struct SeasonalEvent: Equatable, Sendable, Identifiable {
    public let id: String            // the season letter used in save keys: "a", "c", "d", "f"
    public let name: String
    public let contentKey: String    // events.json set
    public let world: Int            // whose rules the levels use
    public let prize: Int            // collectible number
    public let from: [Int], to: [Int]   // [month, day], inclusive; may run over New Year
}

public enum Events {
    public static let all: [SeasonalEvent] = [
        .init(id: "a", name: "Winter Week", contentKey: "eva", world: 4, prize: 35, from: [12, 20], to: [1, 2]),
        .init(id: "c", name: "Spring Stitch", contentKey: "evc", world: 3, prize: 37, from: [3, 28], to: [4, 12]),
        .init(id: "d", name: "Summer Fair", contentKey: "evd", world: 1, prize: 38, from: [7, 1], to: [7, 14]),
        .init(id: "f", name: "Autumn Harvest", contentKey: "evf", world: 0, prize: 40, from: [11, 15], to: [11, 30]),
    ]
    public static func find(_ id: String) -> SeasonalEvent? { all.first { $0.id == id } }

    /// The event running on a date, if any, with the save key for that run (season letter + year it began).
    public static func current(on date: Date = Date(), calendar: Calendar = .current) -> EventPlan? {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        guard let y = c.year, let m = c.month, let d = c.day else { return nil }
        let md = m * 100 + d
        for e in all {
            let a = e.from[0] * 100 + e.from[1], b = e.to[0] * 100 + e.to[1]
            let inside = a <= b ? (md >= a && md <= b) : (md >= a || md <= b)
            if inside { return EventPlan(event: e, year: (a > b && md <= b) ? y - 1 : y) }
        }
        return nil
    }
}

/// What the placard on the level page says: the running event and the time it has left, or the next one and the time until it opens.
public struct EventSign: Equatable, Sendable {
    public let word: String, time: String, running: Bool

    init(word: String, time: String, running: Bool) { self.word = word; self.time = time; self.running = running }

    public init(on now: Date = Date(), calendar: Calendar = .current) {
        if let plan = Events.current(on: now, calendar: calendar) {
            let e = plan.event, over = e.to[0] < e.from[0]
            let last = calendar.date(from: DateComponents(year: plan.year + (over ? 1 : 0), month: e.to[0], day: e.to[1])) ?? now
            let end = calendar.date(byAdding: .day, value: 1, to: last) ?? last
            word = Self.word(e.id); time = Self.left(end.timeIntervalSince(now)); running = true
        } else {
            let y = calendar.component(.year, from: now)
            var best: (String, Date)?
            for e in Events.all {
                for year in [y, y + 1] {
                    guard let d = calendar.date(from: DateComponents(year: year, month: e.from[0], day: e.from[1])), d > now else { continue }
                    if best == nil || d < best!.1 { best = (e.id, d) }
                }
            }
            word = Self.word(best?.0 ?? ""); running = false
            let opens = best?.1 ?? now, shift = calendar.timeZone.secondsFromGMT(for: opens) - calendar.timeZone.secondsFromGMT(for: now)      // whole days stay whole when the clocks change
            time = Self.left(opens.timeIntervalSince(now) + Double(shift), brief: true)
        }
    }

    static func word(_ id: String) -> String { ["a": "WINTER", "c": "SPRING", "d": "SUMMER", "f": "HARVEST"][id] ?? "EVENT" }

    /// "14d", "2d 14h", "5h 20m", "8m"; the brief form keeps only the first part.
    static func left(_ seconds: Double, brief: Bool = false) -> String {
        let m = max(1, Int((seconds / 60).rounded(.up))), d = m / 1440, h = m / 60 % 24, r = m % 60
        if d > 9 { return "\(d)d" }
        if d > 0 { return h == 0 || brief ? "\(d)d" : "\(d)d \(h)h" }
        if h > 0 { return r == 0 || brief ? "\(h)h" : "\(h)h \(r)m" }
        return "\(m)m"
    }
}

public struct EventPlan: Equatable, Sendable {
    public let event: SeasonalEvent
    public let year: Int
    public var key: String { "\(event.id)\(year)" }

    public func level(_ i: Int, content: Content = .shared) -> Level { content.events["ev" + event.id]?[i] ?? content.events[event.contentKey]![i] }
    public func done(_ p: Profile) -> Int { min(5, p.events[key] ?? 0) }
    /// Levels go in order: level `i` can be played once the ones before it are done (and replayed after).
    public func canPlay(_ i: Int, profile p: Profile) -> Bool { i >= 0 && i < 5 && i <= done(p) }
}

public extension LevelSession {
    /// Start a level of the running event. Nil when it is locked behind an earlier level.
    init?(event plan: EventPlan, level i: Int, profile: Profile, content: Content = .shared) {
        guard plan.canPlay(i, profile: profile) else { return nil }
        self.init(eventPuzzle: Puzzle(level: content.events[plan.event.contentKey]![i], world: content.worlds[plan.event.world].id), plan: plan, index: i)
    }
}
