import XCTest
@testable import PurlCore

final class ProfileTests: XCTestCase {
    func win(_ level: Level, world: String, hints: Int = 0, earlyTyped: Bool = false) -> PuzzleState {
        var p = Puzzle(level: level, world: world, deal: .solved)
        var s = p.state; s.used = hints; s.early = earlyTyped ? 2 : 0; p = Puzzle(level: level, world: world, saved: s); return p.state
    }
    let c = Content.shared

    func testNewProfileAndOpeningWorlds() {
        var p = Profile()
        XCTAssertTrue(p.isOpen(world: 0)); XCTAssertFalse(p.isOpen(world: 1))
        XCTAssertTrue(p.canPlay(world: 0, level: 0)); XCTAssertFalse(p.canPlay(world: 0, level: 1))
        p.prog[0] = 49; XCTAssertFalse(p.isOpen(world: 1)); XCTAssertEqual(p.currentLevel, 49)
        p.prog[0] = 50
        XCTAssertTrue(p.isOpen(world: 1)); XCTAssertFalse(p.isOpen(world: 2)); XCTAssertEqual(p.currentLevel, 50)
        p.prog[3] = 2; XCTAssertTrue(p.isOpen(world: 3)); XCTAssertEqual(p.currentLevel, 50)      // progress of its own keeps a world open
        p.prog = [50, 50, 50, 50, 50, 50, 0]
        XCTAssertEqual(p.currentLevel, 300); XCTAssertFalse(p.isOpen(world: 6)); XCTAssertFalse(p.canPlay(world: 6, level: 0))       // still to come
        XCTAssertEqual(Profile.number(world: 5, level: 49), 300)
    }

    func testFirstFinishPaysAndOpensNextLevel() {
        var p = Profile()
        let lv = c.level(world: 0, index: 0)
        let a = p.finishLevel(world: 0, level: 0, puzzle: win(lv, world: "wool"))
        XCTAssertEqual(a.buttons, 35); XCTAssertTrue(a.first); XCTAssertEqual(a.stars, 3)
        XCTAssertEqual(p.prog[0], 1); XCTAssertEqual(p.buttons, 35)
        XCTAssertTrue(p.canPlay(world: 0, level: 1))
        // replaying pays 5, plus 10 for each star better than before
        let b = p.finishLevel(world: 0, level: 0, puzzle: win(lv, world: "wool", hints: 2))
        XCTAssertEqual(b.buttons, 5); XCTAssertFalse(b.first)
        let r = p.finishLevel(world: 0, level: 0, puzzle: win(lv, world: "wool", earlyTyped: true))
        XCTAssertEqual(r.buttons, 5 + 10); XCTAssertTrue(r.rosette)       // 4 stars vs 3 before
        XCTAssertEqual(p.rate[0][0], 4); XCTAssertEqual(p.totalRosettes, 1)
    }

    func testEarlyBonusLettersPayExtra() {
        var p = Profile()
        let a = p.finishLevel(world: 0, level: 0, puzzle: win(c.level(world: 0, index: 0), world: "wool", earlyTyped: true))
        XCTAssertEqual(a.buttons, 35 + 2 * 10)
    }

    func testCollectiblesWaitAtFinds() {
        var p = Profile(); p.prog[0] = 4
        let a = p.finishLevel(world: 0, level: 4, puzzle: win(c.level(world: 0, index: 4), world: "wool"))
        XCTAssertEqual(a.collectible, 0); XCTAssertEqual(p.owned, [0])
        let b = p.finishLevel(world: 0, level: 4, puzzle: win(c.level(world: 0, index: 4), world: "wool"))
        XCTAssertNil(b.collectible)
    }

    func testLastLevelOfAWorldOpensTheNext() {
        var p = Profile(); p.prog[0] = 49
        let a = p.finishLevel(world: 0, level: 49, puzzle: win(c.level(world: 0, index: 49), world: "wool"))
        XCTAssertEqual(a.buttons, 35); XCTAssertTrue(a.finishedWorld); XCTAssertTrue(p.isDressed(world: 0))
        XCTAssertTrue(p.canPlay(world: 1, level: 0)); XCTAssertFalse(p.canPlay(world: 0, level: 50))
        XCTAssertEqual(Profile.released * 3, (0..<Profile.released).flatMap { w in Pay.finds.prefix(3).indices.map { Pay.find(world: w, at: $0) } }.reduce(into: Set<Int>()) { $0.insert($1) }.count)
    }

    func testDailyStreakSpareAndGifts() {
        var p = Profile(); let st = PuzzleState()
        XCTAssertEqual(p.finishDaily(day: 100, puzzle: st).streak, 1)
        XCTAssertEqual(p.finishDaily(day: 101, puzzle: st).streak, 2)
        let third = p.finishDaily(day: 102, puzzle: st)
        XCTAssertEqual(third.streak, 3); XCTAssertEqual(third.collectibles, [14])
        // miss one day: the spare yarn saves it
        let saved = p.finishDaily(day: 104, puzzle: st)
        XCTAssertTrue(saved.usedSpare); XCTAssertEqual(saved.streak, 4); XCTAssertEqual(p.spare, 0)
        // miss another with no spare: back to one
        XCTAssertEqual(p.finishDaily(day: 107, puzzle: st).streak, 1)
        XCTAssertEqual(p.best, 4); XCTAssertEqual(p.buttons, 5 * 50)
    }

    func testEventNeedsFiveLevelsForItsPrize() {
        var p = Profile(); let st = PuzzleState()
        for i in 0..<4 { XCTAssertNil(p.finishEvent(key: "a2026", index: i, collectible: 35, puzzle: st).collectible) }
        XCTAssertEqual(p.finishEvent(key: "a2026", index: 4, collectible: 35, puzzle: st).collectible, 35)
    }

    func testLadderClaimsOncePerDayAndAdvances() {
        var p = Profile()
        XCTAssertEqual(p.claimLadder(date: "2026-12-29"), .buttons(20))
        XCTAssertNil(p.claimLadder(date: "2026-12-29"))
        p.newDay(date: "2026-12-30")
        XCTAssertEqual(p.ladderDay, 2); XCTAssertEqual(p.claimLadder(date: "2026-12-30"), .hints(1))
        p.ladderDay = 7; p.ladderClaimed = false
        XCTAssertEqual(p.claimLadder(date: "2026-12-31"), .collectible(20))
    }

    func testNewDayNeverRefillsHintsOrChecks() {
        var p = Profile(); p.hints = 0; p.checks = 1; p.today = "2026-12-28"
        p.newDay(date: "2026-12-29")
        XCTAssertEqual(p.hints, 0); XCTAssertEqual(p.checks, 1)
        p.hints = 9; p.newDay(date: "2026-12-30"); XCTAssertEqual(p.hints, 9)   // never lowered
    }

    func testSanitizedRejectsDamage() {
        var p = Profile()
        p.prog = [99, -4, 3, 0, 0, 0, 0]; p.buttons = -50; p.hints = 5000
        p.owned = [1, 1, 500, -3, 2]; p.placed = [3: 1, 4: 2, 5: 99, 70: 1]
        p.rate[0][0] = 9
        let s = p.sanitized()
        XCTAssertEqual(s.prog[0], 50); XCTAssertEqual(s.prog[1], 0); XCTAssertEqual(s.buttons, 0); XCTAssertEqual(s.hints, 999)
        XCTAssertEqual(s.owned, [1, 2]); XCTAssertEqual(s.placed, [3: 1, 4: 2]); XCTAssertEqual(s.rate[0][0], 4)
        XCTAssertGreaterThanOrEqual(s.rate[0][19], 1)   // a level finished earlier keeps its first star
    }

    func testCodableRoundTripAndDayClock() throws {
        var p = Profile(); p.buttons = 123; p.owned = [3]; p.events["a2026"] = 2; p.placed = [5: 3]
        let d = try JSONEncoder().encode(p)
        XCTAssertEqual(try JSONDecoder().decode(Profile.self, from: d), p)
        // 1970-01-01 is day 0; the web build puts Monday on world 0
        var cal = Calendar(identifier: .gregorian); cal.timeZone = TimeZone(identifier: "UTC")!
        XCTAssertEqual(DayClock.dayNumber(Date(timeIntervalSince1970: 0), calendar: cal), 0)
        XCTAssertEqual(DayClock.world(forDay: 0), 3)        // Thursday 1 Jan 1970 -> Clay Garden
        XCTAssertEqual((0..<7).map { DayClock.world(forDay: $0 + 4) }, [0, 1, 2, 3, 4, 5, 6])   // Mon..Sun
    }
}

final class StoreTests: XCTestCase {
    func tmp() -> URL { FileManager.default.temporaryDirectory.appendingPathComponent("purl-\(UUID().uuidString)") }
    final class Fake: CloudMirror { var data: Data?; func fetch() -> Data? { data }; func push(_ d: Data) { data = d } }

    func testSaveLoadAndBackup() throws {
        let s = ProfileStore(folder: tmp())
        XCTAssertEqual(s.load(), Profile())                       // nothing saved: a new game
        var p = Profile(); p.buttons = 40; XCTAssertTrue(s.save(p))
        p.buttons = 90; XCTAssertTrue(s.save(p))
        XCTAssertEqual(s.load().buttons, 90)
        // a corrupt main file falls back to the backup (the previous good save)
        try Data("not json".utf8).write(to: s.file)
        XCTAssertEqual(s.load().buttons, 40)
    }

    func testCloudMirrorUsedWhenNothingLocal() {
        let cloud = Fake(); let a = ProfileStore(folder: tmp(), cloud: cloud)
        var p = Profile(); p.prog[0] = 7; a.save(p)
        let b = ProfileStore(folder: tmp(), cloud: cloud)           // a second device
        XCTAssertEqual(b.load().prog[0], 7)
    }

    func testFurtherAlongNeverMixes() {
        var a = Profile(); a.prog[0] = 5; var b = Profile(); b.prog[0] = 9
        XCTAssertEqual(ProfileStore.furtherAlong(a, b).prog[0], 9)
    }
}
