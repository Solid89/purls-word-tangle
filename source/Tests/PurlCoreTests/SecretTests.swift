import XCTest
@testable import PurlCore

final class SecretTests: XCTestCase {
    let msgs = Content.shared.messages

    /// Solve a message by typing the right letter under each open symbol.
    func solve(_ i: Int, hintCount: Int = 0) -> SecretPuzzle {
        var p = SecretPuzzle(msgs[i]); var guardN = 0
        for _ in 0..<hintCount { p.hint() }
        while !p.state.won && guardN < 500 {
            guardN += 1
            let sel = p.state.sel
            if p.put(p.m.real(sel)) == .refused {
                guard let next = p.open().first(where: { p.state.val[$0] != p.m.real($0) }) else { break }
                p.select(next)
            }
        }
        return p
    }

    func testEveryMessageCanBeSolved() {
        for i in 0..<msgs.count { XCTAssertTrue(solve(i).state.won, "message \(i) \(msgs[i].title)") }
    }

    func testEveryMessageSolvableByHintsAlone() {
        for i in 0..<msgs.count {
            var p = SecretPuzzle(msgs[i]); var n = 0
            while !p.state.won && n < 400 { n += 1; if !p.hint() { break } }
            XCTAssertTrue(p.state.won, "message \(i)")
        }
    }

    func testSameLetterGoesUnderEverySymbolAndGivenLettersStay() {
        var p = SecretPuzzle(msgs[0])
        XCTAssertEqual(p.state.val["H"], "H")                 // a given letter starts filled
        let before = p.open().count
        p.select(p.open().first!)
        let s = p.state.sel
        p.put(p.m.real(s))
        XCTAssertLessThan(p.open().count, before - 0)         // one symbol fills every square with it
        XCTAssertEqual(p.value(s), p.m.real(s))
        XCTAssertFalse(p.locked().contains("Z"))
    }

    func testCheckMarksWrongAndPaysCleanOnlyWhenNoSlip() {
        var p = SecretPuzzle(msgs[0])
        let s = p.state.sel
        let wrong: Character = p.m.real(s) == "Q" ? "X" : "Q"
        p.put(wrong)
        XCTAssertEqual(p.check(), 1)
        XCTAssertTrue(p.state.bad.contains(s))
        XCTAssertTrue(p.state.slip)
        var q = SecretPuzzle(msgs[0]); q.hint()
        XCTAssertEqual(q.state.used, 1)
    }

    func testMessagePaysOnceAndOpensNext() {
        var pr = Profile(); pr.prog[0] = 6
        XCTAssertTrue(pr.canRead(message: 0)); XCTAssertFalse(pr.canRead(message: 1))
        let p = solve(0)
        XCTAssertEqual(p.shone, 4)
        let paid = pr.finishMessage(0, puzzle: p)
        XCTAssertEqual(paid?.buttons, 55); XCTAssertEqual(pr.buttons, 55)
        XCTAssertNil(pr.finishMessage(0, puzzle: p)); XCTAssertEqual(pr.buttons, 55)
        XCTAssertTrue(pr.canRead(message: 1)); XCTAssertTrue(pr.canRead(message: 0))
    }

    func testQuiltStaysClosedUntilFiveLevels() {
        var pr = Profile(); XCTAssertFalse(pr.canRead(message: 0))
        pr.prog[0] = 5; XCTAssertTrue(pr.canRead(message: 0))
        XCTAssertEqual(pr.messageWorldsOpen, 1)
        pr.prog[1] = 5; XCTAssertEqual(pr.messageWorldsOpen, 1)          // still has unread messages in world 1
        for i in 0..<10 { pr.messages[i] = 2 }
        XCTAssertEqual(pr.messageWorldsOpen, 2)
    }

    func testHintsUsedLowerStars() {
        let p = solve(0, hintCount: 2)
        XCTAssertTrue(p.state.won)
        XCTAssertEqual(p.shone, 1)
    }
}
