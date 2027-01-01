import XCTest
@testable import PurlCore

final class AwardsFolderTests: XCTestCase {
    private func win(_ p: inout Profile, _ w: Int, _ l: Int, early: Int = 1, day: Int) {
        var s = Puzzle(level: Content.shared.level(world: w, index: l), world: Content.shared.worlds[w].id).state; s.early = early
        p.finishLevel(world: w, level: l, puzzle: s, today: day)
    }
    func testAnAwardKeepsTheDayItWasReached() {
        var p = Profile(); win(&p, 0, 0, day: 20_600); win(&p, 0, 1, day: 20_601)
        XCTAssertEqual(p.stats.on?["r1"], 20_600); XCTAssertEqual(p.stats.on?["first-stitch"], 20_600); XCTAssertNil(p.stats.on?["r2"])
    }
    func testAnOlderSaveLoadsAndItsAwardsHaveNoDay() throws {
        var old = Profile(); old.rate[0][0] = 4; old.rosette[0][0] = true; old.prog[0] = 1
        let json = #"{"earned":5,"spent":0,"dailies":0,"unaided":0,"claimed":["first-stitch"],"seen":[]}"#
        old.statsRecord = try JSONDecoder().decode(StatsRecord.self, from: Data(json.utf8))
        XCTAssertNil(old.stats.on)
        win(&old, 0, 1, day: 20_600)
        XCTAssertEqual(old.stats.on?["r1"], 0); XCTAssertEqual(old.sanitized().stats.on?["r1"], 0); XCTAssertEqual(old.stats.claimed, ["first-stitch"])
    }
    func testSpringAndWorldRosettes() {
        var p = Profile(); let april = DayClock.dayNumber(DateComponents(calendar: .current, year: 2027, month: 4, day: 10).date!)
        win(&p, 3, 0, day: april); win(&p, 3, 0, day: april); win(&p, 4, 0, day: april + 120)       // the same rosette counts once; August is not spring
        func n(_ id: String) -> Int { p.progress(RosetteAward.all.first { $0.id == id }!) }
        XCTAssertEqual(n("r3"), 1); XCTAssertEqual(n("r4"), 1); XCTAssertEqual(n("r7"), 1); XCTAssertEqual(n("r8"), 1); XCTAssertEqual(n("r1"), 2)
    }
    func testMergeKeepsTheEarliestDay() {
        var a = Profile(), b = Profile(); a.stats.on = ["r1": 9, "r2": 20]; b.stats.on = ["r1": 5]; a.stats.spring = 2
        let m = ProfileMerge.merge(a, b); XCTAssertEqual(m.stats.on, ["r1": 5, "r2": 20]); XCTAssertEqual(m.stats.spring, 2)
    }
}
