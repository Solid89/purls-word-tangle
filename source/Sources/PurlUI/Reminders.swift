#if canImport(SwiftUI) && canImport(UserNotifications)
import Foundation
import UserNotifications

/// Local notifications only: one gentle daily reminder, no server, no tracking. Asks permission only when the
/// player turns reminders on.
enum Reminders {
    static let id = "purl.daily"

    static func update(enabled: Bool) {
        let center = UNUserNotificationCenter.current()
        guard enabled else { center.removePendingNotificationRequests(withIdentifiers: [id]); return }
        center.requestAuthorization(options: [.alert, .sound]) { granted, _ in
            guard granted else { return }
            let content = UNMutableNotificationContent()
            content.title = S.remindTitle
            content.body = S.remindBody
            var when = DateComponents(); when.hour = 18; when.minute = 0
            let request = UNNotificationRequest(identifier: id, content: content, trigger: UNCalendarNotificationTrigger(dateMatching: when, repeats: true))
            center.removePendingNotificationRequests(withIdentifiers: [id])
            center.add(request)
        }
    }
}
#endif
