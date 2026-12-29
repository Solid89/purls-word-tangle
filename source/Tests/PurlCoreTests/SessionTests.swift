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

final class EventTests: XCTestCase {
    func date(_ y: Int, _ m: Int, _ d: Int) -> Date { var c = Calendar(identifier: .gregorian); c.timeZone = TimeZone(identifier: "UTC")!; return c.date(from: DateComponents(year: y, month: m, day: d, hour: 12))! }
    var cal: Calendar { var c = Calendar(identifier: .gregorian); c.timeZone = TimeZone(identifier: "UTC")!; return c }

    func testWindowsAndNewYearKey() {
        XCTAssertEqual(Events.current(on: date(2026, 12, 25), calendar: cal)?.key, "a2026")
        XCTAssertEqual(Events.current(on: date(2027, 1, 1), calendar: cal)?.key, "a2026")      // still the same Winter Week
        XCTAssertNil(Events.current(on: date(2027, 1, 3), calendar: cal))
        XCTAssertEqual(Events.current(on: date(2027, 4, 1), calendar: cal)?.event.name, "Spring Stitch")
        XCTAssertEqual(Events.current(on: date(2027, 7, 10), calendar: cal)?.event.name, "Summer Fair")
        XCTAssertEqual(Events.current(on: date(2027, 11, 20), calendar: cal)?.event.name, "Autumn Harvest")
        XCTAssertNil(Events.current(on: date(2027, 2, 12), calendar: cal))                      // Sweetheart is not in v1
        XCTAssertNil(Events.current(on: date(2027, 10, 30), calendar: cal))                     // nor Spooky
    }

    func testFiveLevelsInOrderThenPrizeOnce() {
        var p = Profile()
        let plan = Events.current(on: date(2026, 12, 25), calendar: cal)!
        XCTAssertNil(LevelSession(event: plan, level: 1, profile: p))
        for i in 0..<5 {
            var s = LevelSession(event: plan, level: i, profile: p)!
            var n = 0
            while !s.isWon && n < 300 {
                n += 1
                guard let c = s.puzzle.firstWrong(from: s.puzzle.state.sel.w) else { break }
                s.tap(c, profile: &p); s.type(s.model.letter(c), profile: &p)
            }
            XCTAssertTrue(s.isWon, "event level \(i)")
            XCTAssertEqual(p.events["a2026"], i + 1)
            XCTAssertEqual(s.eventAward?.collectible != nil, i == 4)
        }
        XCTAssertTrue(p.owned.contains(35)); XCTAssertEqual(p.progress(Achievements.find("winter-week")!), 1)
        XCTAssertNotNil(LevelSession(event: plan, level: 4, profile: p))        // replay stays possible
    }

    func testEveryEventLevelBuilds() {
        for e in Events.all { for i in 0..<5 { _ = EventPlan(event: e, year: 2026).level(i).rows } }
    }
}
