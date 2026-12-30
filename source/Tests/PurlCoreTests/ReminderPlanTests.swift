import XCTest
@testable import PurlCore

final class ReminderPlanTests: XCTestCase {
    func testTodayIsSkippedWhenDailyIsDone() {
        let items = ReminderPlan.items(today: 100, lastDaily: 100, streak: 4, pastReminderTime: false)
        XCTAssertEqual(items.map(\.offset), [1, 2, 3, 4])
        XCTAssertTrue(items.allSatisfy { $0.kind == .daily })
    }
    func testTodayIsSkippedAfterSixPM() {
        XCTAssertEqual(ReminderPlan.items(today: 100, lastDaily: 99, streak: 0, pastReminderTime: true).map(\.offset), [1, 2, 3, 4])
    }
    func testStreakAtRiskOnlyTodayAndOnlyWithAStreak() {
        let with = ReminderPlan.items(today: 100, lastDaily: 99, streak: 6, pastReminderTime: false)
        XCTAssertEqual(with.first?.kind, .streakAtRisk(6)); XCTAssertEqual(with.dropFirst().first?.kind, .daily)
        XCTAssertEqual(ReminderPlan.items(today: 100, lastDaily: 90, streak: 0, pastReminderTime: false).first?.kind, .daily)
    }
    func testCappedRunAndVariedWording() {
        let items = ReminderPlan.items(today: 7, lastDaily: 0, streak: 0, pastReminderTime: false)
        XCTAssertEqual(items.count, ReminderPlan.runOfDays)                          // never an endless stream
        XCTAssertEqual(Set(items.map(\.variant)).count, items.count)                 // consecutive days don't repeat the wording
        XCTAssertTrue(items.allSatisfy { (0..<ReminderPlan.variants).contains($0.variant) })
        XCTAssertTrue(ReminderPlan.items(today: 7, lastDaily: 0, streak: 0, pastReminderTime: false, days: 0).isEmpty)
    }
}
