#if canImport(SwiftUI) && canImport(UserNotifications)
import Foundation
import UserNotifications
import PurlCore

/// Local notifications only: a short run of gentle 6 pm reminders with friendly, varied wording. No server, no tracking.
/// Nothing is asked or scheduled until the player turns reminders on; a day already played gets none, and if the player
/// never comes back the run simply ends. The plan itself (`ReminderPlan`) is in PurlCore and tested.
enum Reminders {
    static let prefix = "purl.daily."

    /// Rebuild the scheduled reminders from the saved game. Call at launch, after a daily is finished, and when the toggle changes.
    static func refresh(enabled: Bool, profile: Profile, now: Date = Date()) {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: (0..<ReminderPlan.runOfDays).map { prefix + "\($0)" } + ["purl.daily"])
        guard enabled else { return }
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
            guard granted else { return }
            let cal = Calendar.current
            let past = cal.component(.hour, from: now) >= ReminderPlan.hour
            let items = ReminderPlan.items(today: DayClock.dayNumber(now), lastDaily: profile.lastDaily, streak: profile.streak, pastReminderTime: past)
            for item in items {
                guard let day = cal.date(byAdding: .day, value: item.offset, to: now) else { continue }
                var when = cal.dateComponents([.year, .month, .day], from: day); when.hour = ReminderPlan.hour; when.minute = 0
                let content = UNMutableNotificationContent()
                content.title = S.remindTitle
                content.body = S.remindBody(item)
                let request = UNNotificationRequest(identifier: prefix + "\(item.offset)", content: content,
                                                    trigger: UNCalendarNotificationTrigger(dateMatching: when, repeats: false))
                center.add(request)
            }
        }
    }
}
#endif
