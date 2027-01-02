import XCTest
@testable import PurlCore

final class EventSignTests: XCTestCase {
    private func sign(_ y: Int, _ m: Int, _ d: Int, _ h: Int = 0, _ min: Int = 0) -> EventSign {
        var c = Calendar(identifier: .gregorian); c.timeZone = TimeZone(identifier: "America/New_York")!
        return EventSign(on: c.date(from: DateComponents(year: y, month: m, day: d, hour: h, minute: min))!, calendar: c)
    }
    func testRunningEventCountsDownToItsLastMidnight() {
        XCTAssertEqual(sign(2026, 12, 31, 10), EventSign(word: "WINTER", time: "2d 14h", running: true))        // over New Year
        XCTAssertEqual(sign(2027, 1, 2, 18, 30).time, "5h 30m")
        XCTAssertEqual(sign(2027, 1, 2, 23, 59).time, "1m")
        XCTAssertEqual(sign(2027, 7, 1), EventSign(word: "SUMMER", time: "14d", running: true))
        XCTAssertEqual(sign(2027, 11, 30).time, "1d")
    }
    func testBetweenEventsItNamesTheNextOne() {
        XCTAssertEqual(sign(2027, 1, 3), EventSign(word: "SPRING", time: "84d", running: false))
        XCTAssertEqual(sign(2027, 12, 1), EventSign(word: "WINTER", time: "19d", running: false))
        XCTAssertEqual(sign(2027, 6, 30, 13), EventSign(word: "SUMMER", time: "11h", running: false))
    }
}
