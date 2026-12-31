import XCTest
@testable import PurlCore

final class ShowcaseTests: XCTestCase {
    func testShowcaseIsAValidSaveWithSomethingOnEveryScreen() {
        let p = Profile.showcase()
        XCTAssertEqual(p, p.sanitized())
        XCTAssertTrue(p.isOpen(world: 3)); XCTAssertFalse(p.isOpen(world: 5))
        XCTAssertGreaterThan(p.totalStars, 40); XCTAssertGreaterThan(p.totalRosettes, 5)
        XCTAssertTrue(p.hasMoonlight); XCTAssertFalse(p.placed.isEmpty)
        XCTAssertGreaterThan(p.messages.filter { $0 > 0 }.count, 10)
    }
}
