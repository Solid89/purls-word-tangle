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
    func testMoonlightOpensTwoExtraSpaces() {
        var p = profile()
        XCTAssertFalse(p.hasMoonlight); XCTAssertFalse(p.place(3, in: Profile.moonlightSpaces[0]))   // closed until it is owned
        p.owned.append(Profile.moonlight)
        XCTAssertTrue(p.place(3, in: Profile.moonlightSpaces[0])); XCTAssertTrue(p.place(5, in: Profile.moonlightSpaces[1]))
        XCTAssertFalse(p.place(20, in: Profile.homeSpaces + 2))                                       // only two extra spaces
        XCTAssertEqual(p.placed[Profile.homeSpaces], 3)
    }
    func testExtraSpaceItemsDroppedOnLoadWithoutMoonlight() {
        var p = profile(); p.owned.append(Profile.moonlight); p.place(3, in: Profile.homeSpaces); p.place(5, in: 4)
        var q = p; q.owned.removeAll { $0 == Profile.moonlight }
        XCTAssertNil(q.sanitized().placed[Profile.homeSpaces]); XCTAssertEqual(q.sanitized().placed[4], 5)
        XCTAssertEqual(p.sanitized().placed[Profile.homeSpaces], 3)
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
        var p = Profile(); p.messages[0] = 2; p.messages[3] = 4; p.messages[69] = 1     // each entry is the stars of one message
        XCTAssertEqual(p.hung, [0, 3, 69])
    }
}
