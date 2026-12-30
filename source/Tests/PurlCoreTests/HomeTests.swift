import XCTest
@testable import PurlCore

final class HomeTests: XCTestCase {
    private func profile() -> Profile { var p = Profile(); p.owned = [3, 5, 20]; p.buttons = 400; return p }

    func testPlaceMoveAndSwap() {
        var p = profile()
        XCTAssertTrue(p.place(3, in: 0)); XCTAssertTrue(p.place(5, in: 1))
        XCTAssertTrue(p.place(3, in: 1))                       // 3 moves onto 5's space: they trade
        XCTAssertEqual(p.placed[1], 3); XCTAssertEqual(p.placed[0], 5)
        XCTAssertEqual(Set(p.placed.values).count, p.placed.count)
    }
    func testCannotPlaceWhatIsNotOwnedOrOffTheShelf() {
        var p = profile()
        XCTAssertFalse(p.place(9, in: 0)); XCTAssertFalse(p.place(3, in: Profile.homeSpaces)); XCTAssertTrue(p.placed.isEmpty)
    }
    func testLooseAndUnplace() {
        var p = profile(); p.place(3, in: 4)
        XCTAssertEqual(p.loose, [5, 20]); p.unplace(slot: 4); XCTAssertEqual(p.loose, [3, 5, 20])
    }
    func testBuyDecoration() {
        let steps = [[21, 150], [22, 250]]
        var p = profile()
        XCTAssertEqual(p.shopPrice(21, steps: steps), 150); XCTAssertNil(p.shopPrice(20, steps: steps))
        XCTAssertTrue(p.buyDecoration(21, steps: steps)); XCTAssertEqual(p.buttons, 250); XCTAssertTrue(p.owned.contains(21))
        XCTAssertFalse(p.buyDecoration(21, steps: steps))      // already owned
        XCTAssertTrue(p.buyDecoration(22, steps: steps)); XCTAssertEqual(p.buttons, 0)       // exactly enough
        XCTAssertFalse(p.buyDecoration(23, steps: [[23, 1]])); XCTAssertEqual(p.buttons, 0)   // broke: refused, nothing taken
    }
    func testHung() {
        var p = Profile(); p.messages = [2, 0, 10, 12]
        XCTAssertEqual(p.hung, [0, 1] + Array(20...39))   // a world's count past ten stays ten
    }
}
