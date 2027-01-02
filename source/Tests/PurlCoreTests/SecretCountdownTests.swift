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

    func testAMessageOpensAtEveryFifthLevelUpToFifty() {
        for w in 0..<Profile.worlds {
            var p = Profile(); p.prog[0] = 50
            for (k, i) in Profile.story(world: w).enumerated() {
                p.prog[w] = max(w == 0 ? 5 : 0, (k + 1) * 5 - 1)
                if !(w == 0 && k == 0) { XCTAssertFalse(w == 0 ? p.canRead(message: i) : p.secretStatus(world: w)?.left == 0) }
                p.prog[w] = (k + 1) * 5
                XCTAssertEqual(p.secretStatus(world: w)?.index, i); XCTAssertEqual(p.secretStatus(world: w)?.left, 0)
                p.messages[i] = 1
            }
            XCTAssertNil(p.secretStatus(world: w)); XCTAssertEqual(p.storyRead(world: w), 10)
            XCTAssertEqual(p.hung, Profile.story(world: w))
        }
        XCTAssertEqual(Profile.storyCount, 70); XCTAssertEqual(Profile.story(world: 6).last, 69)   // the story still ends with the moon
    }

    func testSavesFromTheShorterStoryCarryOn() {
        var p = Profile(); p.prog[0] = 22
        for i in [0, 3, 8, 9] { p.messages[i] = 3 }                // the four of the old story
        XCTAssertEqual(p.secretStatus(world: 0)?.index, 1); XCTAssertEqual(p.secretStatus(world: 0)?.left, 3)
        p.prog[0] = 25; XCTAssertTrue(p.canRead(message: 1)); XCTAssertFalse(p.canRead(message: 2))
    }

    func testAWorldsLastMessageIsOfferedOnTheNextWorldsPage() {
        var p = Profile(); p.prog[0] = 50
        for i in 0..<9 { p.messages[i] = 1 }
        XCTAssertEqual(p.messageWorld(onPage: 1), 0); XCTAssertTrue(p.canRead(message: 9))
        p.messages[9] = 1; XCTAssertEqual(p.messageWorld(onPage: 1), 1)
    }

    func testEverySymbolIsOneOfKellysAndStandsForOneLetter() {
        let all: Set<String> = ["star", "moon", "heart", "diamond", "circle", "triangle", "plus", "square", "target", "squiggle", "bolt", "snowflake", "crown", "key", "bell", "eye", "arrow", "house", "zigzag", "flower", "leaf", "spiral", "butterfly", "sun", "mushroom", "anchor"]
        var used = Set<String>()
        for m in Content.shared.messages {
            let key = m.symbols.filter { $0.key.first!.isLetter }, s = Set(key.values); used.formUnion(s)
            XCTAssertEqual(s.count, key.count, m.title); XCTAssertTrue(s.isSubset(of: all)); XCTAssertFalse(s.isSuperset(of: ["bolt", "zigzag"]), m.title)
        }
        XCTAssertEqual(used, all)
    }

    func testSquaresStandInLines() {
        let m = SecretMessage(Content.shared.messages[0]), x = m.places(solved: [])       // WHO PULLED
        XCTAssertEqual(x[0], -4.5); XCTAssertEqual(x[3], -0.5); XCTAssertEqual(x[8], 4.5)
        let ice = SecretMessage(Content.shared.messages[40]), y = ice.places(solved: [])
        XCTAssertGreaterThan(y[0], y[1])                                                  // the ice shows a line back to front
    }

    func testNothingLeftWhenAllRead() {
        var p = Profile()
        for i in Profile.story(world: 0) { p.messages[i] = 1 }
        XCTAssertNil(p.secretStatus(world: 0))
    }
}
