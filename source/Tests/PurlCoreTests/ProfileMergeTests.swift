import XCTest
@testable import PurlCore

final class ProfileMergeTests: XCTestCase {
    func phone() -> Profile {
        var p = Profile(); p.prog[0] = 12; p.rate[0][3] = 2; p.buttons = 300; p.owned = [1, 5]; p.placed = [0: 1]
        p.messages[4] = 1; p.streak = 3; p.best = 5; p.lastDaily = 100; p.solvedDays = [98, 99, 100]; p.stamp = 10
        p.settings.music = false; return p
    }
    func ipad() -> Profile {
        var p = Profile(); p.prog[0] = 9; p.prog[1] = 4; p.rate[0][3] = 4; p.rate[0][5] = 1; p.buttons = 500; p.owned = [5, 7]; p.placed = [0: 5, 1: 7]
        p.messages[9] = 2; p.streak = 1; p.best = 2; p.lastDaily = 101; p.solvedDays = [101]; p.stamp = 20
        p.settings.sound = false; return p
    }
    func testNothingIsLost() {
        let m = ProfileMerge.merge(phone(), ipad())
        XCTAssertEqual(m.prog[0], 12); XCTAssertEqual(m.prog[1], 4)
        XCTAssertEqual(m.rate[0][3], 4); XCTAssertEqual(m.rate[0][5], 1)
        XCTAssertEqual(m.buttons, 500)
        XCTAssertEqual(m.owned, [1, 5, 7])
        XCTAssertEqual(m.messages[4], 1); XCTAssertEqual(m.messages[9], 2)
        XCTAssertEqual(m.best, 5); XCTAssertEqual(m.solvedDays, [98, 99, 100, 101])
        XCTAssertEqual(m.streak, 1)                       // the iPad played the daily last, so its streak is the live one
        XCTAssertEqual(m.lastDaily, 101)
    }
    func testPlacedItemsKeepOneLayoutWithoutDuplicates() {
        let m = ProfileMerge.merge(phone(), ipad())
        XCTAssertEqual(m.placed[0], 1)                    // this side's layout wins a clash
        XCTAssertEqual(m.placed[1], 7)
        XCTAssertEqual(Set(m.placed.values).count, m.placed.count)
    }
    func testSettingsFollowTheNewestSave() {
        XCTAssertEqual(ProfileMerge.merge(phone(), ipad()).settings, ipad().settings)
        XCTAssertEqual(ProfileMerge.merge(ipad(), phone()).settings, ipad().settings)
    }
    func testOrderDoesNotMatterAndMergingTwiceChangesNothing() {
        let ab = ProfileMerge.merge(phone(), ipad()), ba = ProfileMerge.merge(ipad(), phone())
        XCTAssertEqual(ab.prog, ba.prog); XCTAssertEqual(ab.rate, ba.rate); XCTAssertEqual(ab.owned, ba.owned)
        XCTAssertEqual(ab.buttons, ba.buttons); XCTAssertEqual(ab.streak, ba.streak); XCTAssertEqual(ab.messages, ba.messages)
        XCTAssertEqual(ProfileMerge.merge(ab, phone()).rate, ab.rate)
        XCTAssertEqual(ProfileMerge.merge(ab, ipad()).owned, ab.owned)
    }
    func testPurchasesAndAchievementsUnion() {
        var a = phone(), b = ipad()
        a.purchases.entitlements = ["com.gettribune.purl.pack.outfits"]; a.purchases.handled = ["t1"]
        b.purchases.entitlements = ["com.gettribune.purl.supporter"]; b.purchases.handled = ["t2"]
        a.stats.claimed = ["x"]; b.stats.claimed = ["y"]; a.stats.earned = 40; b.stats.earned = 10
        let m = ProfileMerge.merge(a, b)
        XCTAssertEqual(Set(m.purchases.entitlements), ["com.gettribune.purl.pack.outfits", "com.gettribune.purl.supporter"])
        XCTAssertEqual(Set(m.purchases.handled), ["t1", "t2"])
        XCTAssertEqual(Set(m.stats.claimed), ["x", "y"]); XCTAssertEqual(m.stats.earned, 40)
    }
    func testOldSaveWithoutStampStillLoadsAndStoreMergesCloud() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("purl-merge-\(UUID().uuidString)")
        final class Fake: CloudMirror { var data: Data?; func fetch() -> Data? { data }; func push(_ d: Data) { data = d } }
        let cloud = Fake(); cloud.data = try JSONEncoder().encode(ipad())
        let store = ProfileStore(folder: folder, cloud: cloud)
        store.save(phone())                                // writes this device's copy (and pushes it to the fake cloud)
        cloud.data = try JSONEncoder().encode(ipad())      // another device then uploads its own copy
        let loaded = store.load()
        XCTAssertEqual(loaded.buttons, 500); XCTAssertEqual(loaded.prog[0], 12); XCTAssertEqual(loaded.owned, [1, 5, 7])
        var raw = try JSONSerialization.jsonObject(with: JSONEncoder().encode(phone())) as! [String: Any]
        raw["stamp"] = nil
        XCTAssertNoThrow(try JSONDecoder().decode(Profile.self, from: JSONSerialization.data(withJSONObject: raw)))
    }
}
