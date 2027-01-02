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
            if p.put(sel) == .refused {
                guard let next = p.open().first(where: { p.state.val[$0] != $0 }) else { break }
                p.select(next)
            }
        }
        return p
    }

    /// Every letter lands, and every word dances once, after its last letter.
    func testEveryMessageMovesLikeALevel() {
        for i in 0..<msgs.count {
            var p = SecretPuzzle(msgs[i]), danced: [Int: Int] = [:], n = 0
            let on = p.locked(), open = Set(p.m.cells.filter { !on.contains($0.c) }.map(\.word))
            while !p.state.won, n < 60 {
                n += 1; let old = p; p.hint(); let c = SecretChoreography.plan(from: old, to: p)
                XCTAssertFalse(c.lands.isEmpty, "message \(i)")
                for (w, t) in c.words {
                    danced[w, default: 0] += 1
                    for (k, x) in p.m.cells.enumerated() where x.word == w { XCTAssertGreaterThanOrEqual(t, (c.lands[k] ?? 0) + 0.34, "message \(i)") }
                }
            }
            XCTAssertEqual(Set(danced.keys), open, "message \(i)"); XCTAssertTrue(danced.values.allSatisfy { $0 == 1 }, "message \(i)")
        }
    }

    /// Kelly's ruling: every square of every message shows a symbol from the start, a different one for each letter.
    func testEverySymbolShows() {
        for m in msgs {
            let letters = Set(m.rows.joined().filter { $0 != " " })
            XCTAssertTrue(letters.allSatisfy { $0.isLetter }, m.title)
            XCTAssertEqual(Set(letters.compactMap { m.symbols[String($0)] }).count, letters.count, m.title)
        }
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
        p.put(s)
        XCTAssertLessThan(p.open().count, before - 0)         // one symbol fills every square with it
        XCTAssertEqual(p.value(s), s)
        XCTAssertFalse(p.locked().contains("Z"))
    }

    func testCheckMarksWrongAndPaysCleanOnlyWhenNoSlip() {
        var p = SecretPuzzle(msgs[0])
        let s = p.state.sel
        let wrong: Character = s == "Q" ? "X" : "Q"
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
        XCTAssertFalse(pr.canRead(message: 1)); XCTAssertTrue(pr.canRead(message: 0))   // the next one waits for five more levels
        pr.prog[0] = 9; XCTAssertFalse(pr.canRead(message: 1)); pr.prog[0] = 10; XCTAssertTrue(pr.canRead(message: 1)); XCTAssertFalse(pr.canRead(message: 2))
    }

    func testQuiltStaysClosedUntilFiveLevels() {
        var pr = Profile(); XCTAssertFalse(pr.canRead(message: 0))
        pr.prog[0] = 5; XCTAssertTrue(pr.canRead(message: 0))
        XCTAssertEqual(pr.messageWorldsOpen, 1)
        pr.prog[1] = 4; XCTAssertEqual(pr.messageWorldsOpen, 1)
        pr.prog[1] = 5; XCTAssertEqual(pr.messageWorldsOpen, 2); XCTAssertTrue(pr.canRead(message: 10))   // no need to read every message of the world before
    }

    func testHintsUsedLowerStars() {
        let p = solve(0, hintCount: 2)
        XCTAssertTrue(p.state.won)
        XCTAssertEqual(p.shone, 1)
    }
}

final class MessageDailyTests: XCTestCase {
    func profileWithRead(_ n: Int) -> Profile { var p = Profile(); p.prog[0] = 10; for i in 0..<n { p.messages[i] = 3 }; return p }

    func testModeAlternates() {
        XCTAssertEqual(DailyMode.of(day: 20000), .worlds); XCTAssertEqual(DailyMode.of(day: 20001), .messages)
    }

    func testNoReadMessageMeansNoMessageDaily() {
        XCTAssertNil(MessageDailyPlan(day: 20001, profile: Profile()))
        XCTAssertNil(MessageDailyPlan(day: 20000, profile: profileWithRead(5)))   // an even day is a Worlds day
        XCTAssertNotNil(MessageDailyPlan(day: 20001, profile: profileWithRead(1)))
    }

    func testOnlyReadMessagesAreUsedAndKeyChangesWithDay() {
        let p = profileWithRead(4)
        var seen = Set<Int>(); var keys = Set<String>()
        for d in stride(from: 20001, to: 20041, by: 2) {
            let plan = MessageDailyPlan(day: d, profile: p)!
            XCTAssertLessThan(plan.source, 4); seen.insert(plan.source)
            let m = plan.message()
            XCTAssertEqual(m.rows, Content.shared.messages[plan.source].rows)
            keys.insert(m.symbols.sorted { $0.key < $1.key }.map { "\($0.key)\($0.value)" }.joined())
        }
        XCTAssertEqual(seen.count, 4); XCTAssertGreaterThan(keys.count, 10)
    }

    func testRekeyedKeyIsOneIconPerLetterAndDeterministic() {
        let p = profileWithRead(70)
        for d in stride(from: 20001, to: 20141, by: 2) {
            let plan = MessageDailyPlan(day: d, profile: p)!
            let m = plan.message(), again = plan.message()
            XCTAssertEqual(m, again)
            let letters = m.symbols.filter { $0.key.first!.isLetter }
            XCTAssertEqual(Set(letters.values).count, letters.count, "two letters share an icon on day \(d)")
        }
    }

    func testEveryRekeyedMessageSolvesAndPaysOnce() {
        var p = profileWithRead(70)
        for i in 0..<70 {
            var q = profileWithRead(70); q.messages[i] = 3
            _ = q
        }
        for d in stride(from: 20001, to: 20001 + 2 * 70, by: 2) {
            let plan = MessageDailyPlan(day: d, profile: p)!
            var pz = plan.puzzle(); var n = 0
            while !pz.state.won && n < 500 {
                n += 1
                if pz.put(pz.state.sel) == .refused {
                    guard let next = pz.open().first(where: { pz.state.val[$0] != $0 }) else { break }
                    pz.select(next)
                }
            }
            XCTAssertTrue(pz.state.won, "daily \(d) source \(plan.source)")
        }
        let plan = MessageDailyPlan(day: 20001, profile: p)!
        var pz = plan.puzzle(); var n = 0
        while !pz.state.won && n < 500 { n += 1; if !pz.hint() { break } }
        XCTAssertTrue(pz.state.won)
        let before = p.messages
        let a = p.finishMessageDaily(plan, puzzle: pz)
        XCTAssertEqual(a?.buttons, 50); XCTAssertEqual(p.streak, 1); XCTAssertEqual(p.lastDaily, 20001)
        XCTAssertEqual(p.messages, before)                       // the story message's own state is untouched
        XCTAssertNil(p.finishMessageDaily(plan, puzzle: pz))     // pays once
    }

    func testEveryMessageStartsOnItsFirstOpenSquare() {
        for (i, m) in Content.shared.messages.enumerated() {
            let p = SecretPuzzle(m)
            let open: [Character] = p.open()
            let empty: [Character] = open.filter { p.state.val[$0] == nil }
            let expected: Character = empty.first ?? open.first ?? p.state.sel
            XCTAssertEqual(p.state.sel, expected, "message \(i)")
        }
    }
}
