import XCTest
@testable import PurlCore

final class GameCenterPlanTests: XCTestCase {
    func testEveryInGameAchievementIsMirrored() {
        let r = GameCenterPlan.report(for: Profile())
        XCTAssertEqual(r.achievements.count, Achievements.all.count)
        XCTAssertEqual(Set(r.achievements.keys).count, 29)
        XCTAssertTrue(r.achievements.keys.allSatisfy { $0.hasPrefix("com.gettribune.purl.ach.") })
        XCTAssertTrue(r.achievements.values.allSatisfy { $0 == 0 || $0 <= 100 })
    }
    func testPercentAndScores() {
        var p = Profile(); p.rate[0][0] = 2; p.rate[0][1] = 3; p.best = 5; p.rosette[0][0] = true
        let r = GameCenterPlan.report(for: p)
        XCTAssertEqual(r.achievements[GameCenterPlan.achievementID("first-stitch")], 100)
        XCTAssertEqual(r.achievements[GameCenterPlan.achievementID("star-stitcher")], 5)      // 5 of 100 stars
        XCTAssertEqual(r.achievements[GameCenterPlan.achievementID("week-of-purl")]!, 5.0 / 7 * 100, accuracy: 0.001)
        XCTAssertEqual(r.scores[.totalStars], 5); XCTAssertEqual(r.scores[.bestStreak], 5); XCTAssertEqual(r.scores[.levelsCompleted], 2)
    }
    func testChangesSendOnlyWhatIsNewOrHigher() {
        var p = Profile(); p.rate[0][0] = 1
        let first = GameCenterPlan.report(for: p)
        XCTAssertFalse(first.changes(since: nil).isEmpty)
        XCTAssertTrue(first.changes(since: first).isEmpty)
        p.rate[0][1] = 2
        let delta = GameCenterPlan.report(for: p).changes(since: first)
        XCTAssertEqual(delta.scores[.totalStars], 3); XCTAssertNil(delta.scores[.bestStreak])
        // a lower later value (say, from an older save) is never sent
        XCTAssertTrue(first.changes(since: GameCenterPlan.report(for: p)).isEmpty)
    }
    func testBoardIDsAreThePublishedOnes() {
        XCTAssertEqual(GameCenterPlan.Board.allCases.map(\.id),
                       ["com.gettribune.purl.lb.totalstars", "com.gettribune.purl.lb.beststreak", "com.gettribune.purl.lb.levels"])
    }
}
