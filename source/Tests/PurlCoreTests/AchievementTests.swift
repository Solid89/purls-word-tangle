import XCTest
@testable import PurlCore

final class AchievementTests: XCTestCase {
    func testTwentyNineWithTheApprovedPayouts() {
        let all = Achievements.all
        XCTAssertEqual(all.count, 29)
        XCTAssertEqual(all.filter { $0.group == .main }.count, 17); XCTAssertEqual(all.filter { $0.group == .longTerm }.count, 12)
        XCTAssertEqual(Set(all.map(\.id)).count, 29)
        func pay(_ id: String) -> Achievement.Payout { Achievements.find(id)!.payout }
        XCTAssertEqual(pay("first-stitch"), .buttons(50)); XCTAssertEqual(pay("bonus-first"), .hints(1))
        XCTAssertEqual(pay("star-stitcher"), .checks(2)); XCTAssertEqual(pay("unaided"), .checks(5))
        XCTAssertEqual(pay("thirty-days"), .hints(5)); XCTAssertEqual(pay("button-jar"), .buttons(500))
        let names = Content.shared.collectibles.map(\.id)
        func collectible(_ id: String) -> String? { if case .collectible(let c) = pay(id) { return names[c] } else { return nil } }
        XCTAssertEqual(collectible("rosette-royalty"), "teddy"); XCTAssertEqual(collectible("full-wall"), "spool")
        XCTAssertEqual(collectible("every-message"), "trophy"); XCTAssertEqual(collectible("seven-worlds"), "saturn")
        XCTAssertEqual(collectible("decorator"), "sunny"); XCTAssertEqual(collectible("winter-week"), "snowman")
        XCTAssertEqual(collectible("every-rosette"), "golden"); XCTAssertEqual(collectible("perfect-everything"), "rocket")
        XCTAssertEqual(collectible("year-of-seasons"), "gramo"); XCTAssertEqual(collectible("big-spender"), "gumball")
        XCTAssertEqual(collectible("collector"), "ufo")
    }

    func testFirstStitchClaimsOnceAndPaysOnce() {
        var p = Profile()
        XCTAssertTrue(p.claimable.isEmpty)
        p.rate[0][0] = 2; p.prog[0] = 1
        XCTAssertEqual(p.claimable.map(\.id), ["first-stitch"])
        let c = p.claim("first-stitch")
        XCTAssertEqual(c?.payout, .buttons(50)); XCTAssertEqual(p.buttons, 50)
        XCTAssertNil(p.claim("first-stitch")); XCTAssertEqual(p.buttons, 50)
        XCTAssertNil(p.claim("bonus-first"))            // not reached
        XCTAssertTrue(p.claimable.isEmpty)
    }

    func testCollectiblePayoutOrButtonsIfAlreadyOwned() {
        var p = Profile(); p.rosette[0][0...9] = ArraySlice(repeating: true, count: 10)
        for w in 1..<6 { for j in 0..<10 { p.rosette[w][j] = true } }
        XCTAssertEqual(p.totalRosettes, 60)
        XCTAssertEqual(p.claim("rosette-royalty")?.wasOwned, false); XCTAssertTrue(p.owned.contains(17))
        var q = p; q.stats = StatsRecord(); q.owned = [17]
        let c = q.claim("rosette-royalty")
        XCTAssertEqual(c?.wasOwned, true); XCTAssertEqual(c?.payout, .buttons(100)); XCTAssertEqual(q.buttons, 100)
    }

    func testCountersFromPlay() {
        var p = Profile()
        var st = PuzzleState.testWin(early: 0, used: 0)
        let a = p.finishLevel(world: 0, level: 0, puzzle: st)
        XCTAssertEqual(p.stats.unaided, 1); XCTAssertEqual(p.stats.earned, a.buttons)
        st = PuzzleState.testWin(early: 0, used: 1)
        _ = p.finishLevel(world: 0, level: 1, puzzle: st)
        XCTAssertEqual(p.stats.unaided, 1)               // a hint was used
        p.buttons = 300; XCTAssertTrue(p.spend(buttons: 200)); XCTAssertEqual(p.stats.spent, 200)
        XCTAssertFalse(p.spend(buttons: 500)); XCTAssertEqual(p.stats.spent, 200)
        let d = p.finishDaily(day: 20000, early: 0)
        XCTAssertEqual(p.stats.dailies, 1); XCTAssertEqual(d.buttons, 50)
    }

    func testStatsSurviveSaveAndSanitizeDropsMadeUpClaims() throws {
        var p = Profile(); p.rate[0][0] = 1; p.prog[0] = 1; p.claim("first-stitch")
        var s = p.stats; s.claimed.append("free-gold"); s.earned = -5; p.stats = s
        let back = try JSONDecoder().decode(Profile.self, from: JSONEncoder().encode(p)).sanitized()
        XCTAssertEqual(back.stats.claimed, ["first-stitch"]); XCTAssertEqual(back.stats.earned, 0)
        let old = try JSONEncoder().encode(Profile())
        var obj = try JSONSerialization.jsonObject(with: old) as! [String: Any]; obj["statsRecord"] = nil
        XCTAssertNoThrow(try JSONDecoder().decode(Profile.self, from: JSONSerialization.data(withJSONObject: obj)))
    }

    func testProgressMetrics() {
        var p = Profile()
        p.prog = [50, 50, 0, 0, 0, 0, 0]
        XCTAssertEqual(p.progress(Achievements.find("seven-worlds")!), 2)
        for i in Profile.story(world: 1) { p.messages[i] = 2 }
        XCTAssertEqual(p.progress(Achievements.find("full-wall")!), 10); XCTAssertTrue(p.isReached(Achievements.find("full-wall")!))
        p.rate[2] = Array(repeating: 4, count: 50); p.rosette[2] = Array(repeating: true, count: 50)
        XCTAssertEqual(p.progress(Achievements.find("perfect-world")!), 1)
        p.events = ["a2026": 5, "b2026": 5, "c2025": 3]
        XCTAssertEqual(p.progress(Achievements.find("winter-week")!), 2); XCTAssertEqual(p.progress(Achievements.find("year-of-seasons")!), 2)
    }
}

extension PuzzleState {
    static func testWin(early: Int, used: Int) -> PuzzleState { var s = PuzzleState(); s.won = true; s.early = early; s.used = used; return s }
}

final class SeenTests: XCTestCase {
    func testTutorialsAreShownOnceAndOnlyKnownOnesStick() throws {
        var p = Profile()
        XCTAssertFalse(p.hasSeen(Seen.worldsTutorial))
        p.markSeen(Seen.worldsTutorial); p.markSeen(Seen.worldsTutorial); p.markSeen("made-up")
        XCTAssertTrue(p.hasSeen(Seen.worldsTutorial)); XCTAssertFalse(p.hasSeen(Seen.envelopeIntro))
        XCTAssertEqual(p.stats.seen, [Seen.worldsTutorial])
        let back = try JSONDecoder().decode(Profile.self, from: JSONEncoder().encode(p)).sanitized()
        XCTAssertTrue(back.hasSeen(Seen.worldsTutorial))
    }
}
