import XCTest
@testable import PurlCore

final class SecretCountdownTests: XCTestCase {
    func testCountdownRunsDownThenOpens() {
        var p = Profile()
        XCTAssertEqual(p.secretStatus(world: 0)?.index, 0)
        XCTAssertEqual(p.secretStatus(world: 0)?.left, Profile.levelsPerMessage)
        p.prog[0] = 1
        XCTAssertEqual(p.secretStatus(world: 0)?.left, Profile.levelsPerMessage - 1)
        p.prog[0] = Profile.levelsPerMessage
        XCTAssertEqual(p.secretStatus(world: 0)?.left, 0)        // open: the envelope shows
    }

    func testFinishingAMessageStartsTheCountdownAgain() {
        var p = Profile()
        p.prog[0] = Profile.levelsPerMessage
        p.messages[0] = 1                                          // the first message is read
        let s = p.secretStatus(world: 0)
        XCTAssertEqual(s?.index, 1)
        XCTAssertEqual(s?.left, Profile.levelsPerMessage)         // a padlock with a countdown again
    }

    func testNothingLeftWhenAllRead() {
        var p = Profile()
        for i in 0..<10 { p.messages[i] = 1 }
        XCTAssertNil(p.secretStatus(world: 0))
    }
}
