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
        XCTAssertEqual(s?.index, 3)
        XCTAssertEqual(s?.left, Profile.levelsPerMessage)         // a padlock with a countdown again
    }

    func testMessagesOpenAtLevelsFiveTenFifteenTwenty() {
        for w in 0..<Profile.worlds {
            var p = Profile(); p.prog[0] = 20
            for (k, i) in Profile.story(world: w).enumerated() {
                p.prog[w] = max(w == 0 ? 5 : 0, (k + 1) * 5 - 1)
                if !(w == 0 && k == 0) { XCTAssertFalse(w == 0 ? p.canRead(message: i) : p.secretStatus(world: w)?.left == 0) }
                p.prog[w] = (k + 1) * 5
                XCTAssertEqual(p.secretStatus(world: w)?.index, i); XCTAssertEqual(p.secretStatus(world: w)?.left, 0)
                p.messages[i] = 1
            }
            XCTAssertNil(p.secretStatus(world: w)); XCTAssertEqual(p.storyRead(world: w), 4)
            XCTAssertEqual(p.hung, Profile.story(world: w))
        }
        XCTAssertEqual(Profile.storyCount, 28); XCTAssertEqual(Profile.story(world: 6).last, 69)   // the story still ends with the moon
    }

    func testNothingLeftWhenAllRead() {
        var p = Profile()
        for i in Profile.story(world: 0) { p.messages[i] = 1 }
        XCTAssertNil(p.secretStatus(world: 0))
    }
}
