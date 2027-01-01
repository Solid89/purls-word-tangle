import XCTest
@testable import PurlCore

final class LoadingSayingsTests: XCTestCase {
    func testFirstLaunchStartsWithUntangling() {
        XCTAssertEqual(LoadingSayings.saying(launch: 0), "Untangling letters...")
    }
    func testOnePerLaunchThenWraps() {
        let n = LoadingSayings.all.count
        XCTAssertEqual(LoadingSayings.saying(launch: 1), LoadingSayings.all[1])
        XCTAssertEqual(LoadingSayings.saying(launch: n), LoadingSayings.all[0])
        XCTAssertEqual(LoadingSayings.saying(launch: -3), LoadingSayings.all[n - 3])
        XCTAssertEqual(Set(LoadingSayings.all).count, n)
    }
}
