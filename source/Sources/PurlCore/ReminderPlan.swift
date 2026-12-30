import Foundation

/// What a reminder says it is about (the app turns this into words).
public enum ReminderKind: Equatable, Sendable {
    case daily                      // a gentle "today's puzzle is ready"
    case streakAtRisk(Int)          // today's puzzle isn't done and a streak of this many days would lapse
}

public struct ReminderItem: Equatable, Sendable {
    public let offset: Int          // 0 = today, 1 = tomorrow...
    public let kind: ReminderKind
    public let variant: Int         // which of the `variants` friendly wordings
}

/// The reminders to schedule, worked out from the saved game. Local only, gentle, and capped: a short run of days, one
/// a day at 6 pm, none for a day already played, and nothing at all once the run ends if the player never comes back.
public enum ReminderPlan {
    public static let variants = 6
    public static let runOfDays = 5
    public static let hour = 18

    public static func items(today: Int, lastDaily: Int, streak: Int, pastReminderTime: Bool, days: Int = runOfDays) -> [ReminderItem] {
        var out: [ReminderItem] = []
        for off in 0..<max(0, days) {
            if off == 0 && (lastDaily == today || pastReminderTime) { continue }
            let day = today + off
            let kind: ReminderKind = (off == 0 && streak > 0) ? .streakAtRisk(streak) : .daily
            out.append(ReminderItem(offset: off, kind: kind, variant: ((day % variants) + variants) % variants))
        }
        return out
    }
}
