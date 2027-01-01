import XCTest
@testable import PurlCore

final class DayGoalsTests: XCTestCase {
    func testEachGoalPaysOnceADay() {
        var p = Profile()
        p.noteGoal(day: 9, level: true); p.noteGoal(day: 9, level: true)
        XCTAssertEqual(p.checks, 3); XCTAssertEqual(p.goalsDone(on: 9), [false, false, false])
        p.noteGoal(day: 9, level: true, early: true)
        XCTAssertEqual([p.hints, p.checks], [6, 4]); XCTAssertEqual(p.goalsDone(on: 9), [false, true, true])
        p.finishDaily(day: 9, early: 1)
        XCTAssertEqual(p.hints, 7); XCTAssertEqual(p.goalsDone(on: 9), [true, true, true])
        for _ in 0..<5 { p.noteGoal(day: 9, daily: true, level: true, early: true) }
        XCTAssertEqual([p.hints, p.checks], [7, 4])
        XCTAssertEqual(p.goalsDone(on: 10), [false, false, false])      // a clean clipboard tomorrow
        p.noteGoal(day: 10, early: true); XCTAssertEqual(p.hints, 8)
    }

    func testGoalsSurviveSavingAndMerging() throws {
        var a = Profile(); a.noteGoal(day: 9, level: true); a.noteGoal(day: 9, level: true)
        var b = Profile(); b.noteGoal(day: 9, early: true)
        XCTAssertEqual(ProfileMerge.merge(a, b).goals, DayGoals(day: 9, levels: 2, early: true))
        XCTAssertEqual(ProfileMerge.merge(b, a).goals, ProfileMerge.merge(a, b).goals)
        b.noteGoal(day: 10, daily: true); XCTAssertEqual(ProfileMerge.merge(a, b).goals?.day, 10)
        a.goals?.levels = 99
        XCTAssertEqual(try JSONDecoder().decode(Profile.self, from: JSONEncoder().encode(a)).sanitized().goals?.levels, 3)
    }
}
