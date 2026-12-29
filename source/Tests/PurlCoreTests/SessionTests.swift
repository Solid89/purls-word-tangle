import XCTest
@testable import PurlCore

final class SessionTests: XCTestCase {
    func testLockedLevelsDoNotStart() {
        let p = Profile()
        XCTAssertNotNil(LevelSession(profile: p, world: 0, level: 0))
        XCTAssertNil(LevelSession(profile: p, world: 0, level: 1))
        XCTAssertNil(LevelSession(profile: p, world: 1, level: 0))
    }

    func testHintsComeOutOfTheProfileAndRunOut() {
        var p = Profile(); p.hints = 1
        var s = LevelSession(profile: p, world: 0, level: 0)!
        XCTAssertEqual(s.hint(profile: &p), .used); XCTAssertEqual(p.hints, 0)
        XCTAssertEqual(s.hint(profile: &p), .needsMore); XCTAssertEqual(p.hints, 0)
        XCTAssertEqual(s.puzzle.state.stars, 2)
    }

    func testCheckSpendsACheck() {
        var p = Profile(); p.checks = 2
        var s = LevelSession(profile: p, world: 0, level: 0)!
        XCTAssertEqual(s.check(profile: &p), .used); XCTAssertEqual(p.checks, 1)
        p.checks = 0
        XCTAssertEqual(s.check(profile: &p), .needsMore)
    }

    /// Finish level 1 by typing, check the award lands once and the next level opens.
    func testFinishingPaysOnceAndOpensNext() {
        var p = Profile()
        var s = LevelSession(profile: p, world: 0, level: 0)!
        var guardCount = 0
        while !s.isWon && guardCount < 200 {
            guardCount += 1
            guard let c = s.puzzle.firstWrong(from: s.puzzle.state.sel.w) else { break }
            s.tap(c, profile: &p)
            s.type(s.model.letter(c), profile: &p)
        }
        XCTAssertTrue(s.isWon)
        XCTAssertEqual(s.award?.buttons, 35); XCTAssertEqual(p.buttons, 35); XCTAssertEqual(p.prog[0], 1)
        XCTAssertEqual(s.nextLevel(profile: p), 1)
        s.type("Z", profile: &p)                       // nothing more can pay
        XCTAssertEqual(p.buttons, 35)
    }

    func testMoonKeyboardOffersOnlyRocks() {
        var p = Profile(); p.prog = [10, 10, 10, 10, 10, 10, 0]
        let s = LevelSession(profile: p, world: 6, level: 0)!
        XCTAssertLessThan(s.keyboardLetters().count, 26)
        let w = LevelSession(profile: Profile(), world: 0, level: 0)!
        XCTAssertEqual(w.keyboardLetters().count, 26)
    }
}

final class DailyTests: XCTestCase {
    func testWeekdayWorldAndLending() {
        var p = Profile()
        let monday = (0..<7).first { DayClock.world(forDay: 20000 + $0) == 0 }! + 20000
        XCTAssertEqual(DailyPlan(day: monday, profile: p).playedIn, 0)
        let sat = (0..<7).first { DayClock.world(forDay: 20000 + $0) == 5 }! + 20000
        let plan = DailyPlan(day: sat, profile: p)
        XCTAssertEqual(plan.ownerWorld, 5); XCTAssertEqual(plan.playedIn, 0); XCTAssertTrue(plan.away)
        p.prog = [10, 10, 10, 10, 10, 10, 0]
        XCTAssertFalse(DailyPlan(day: sat, profile: p).away)
    }

    func testEveryDailySlotBuilds() {
        let p = Profile()
        for d in 20000..<20084 { _ = DailyPlan(day: d, profile: p).puzzle() }
    }

    func testDailyPaysOnceAndStreaks() {
        var p = Profile()
        let plan = DailyPlan(day: 20001, profile: p)
        var s = LevelSession(daily: plan, profile: p)!
        var n = 0
        while !s.isWon && n < 200 {
            n += 1
            guard let c = s.puzzle.firstWrong(from: s.puzzle.state.sel.w) else { break }
            s.tap(c, profile: &p); s.type(s.model.letter(c), profile: &p)
        }
        XCTAssertTrue(s.isWon)
        XCTAssertEqual(p.lastDaily, 20001); XCTAssertEqual(p.streak, 1)
        XCTAssertGreaterThanOrEqual(p.buttons, 50)
        let b = p.buttons
        s.type("Z", profile: &p); XCTAssertEqual(p.buttons, b)
        XCTAssertNil(LevelSession(daily: plan, profile: p))     // done today
    }
}
