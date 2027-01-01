import XCTest
@testable import PurlCore

final class StoreCatalogTests: XCTestCase {
    func testLineupAndPricesMatchTheSpec() {
        let by = Dictionary(uniqueKeysWithValues: StoreCatalog.all.map { ($0.name, $0) })
        XCTAssertEqual(StoreCatalog.all.count, 8)
        XCTAssertEqual(by["500 Buttons"]?.usd, "$0.99"); XCTAssertEqual(by["1,500 Buttons"]?.usd, "$2.99"); XCTAssertEqual(by["4,000 Buttons"]?.usd, "$5.99")
        XCTAssertEqual(by["10 Hints + 10 Checks"]?.usd, "$1.99")
        let s = by["Starter Bundle"]!; XCTAssertEqual([s.buttons, s.hints, s.checks, s.usd == "$2.99" ? 1 : 0], [1000, 5, 5, 1])
        XCTAssertEqual(by["Seasonal Home"]?.usd, "$1.99"); XCTAssertEqual(by["Purl Outfits"]?.usd, "$1.99")
        let c = by["Cozy Supporter Bundle"]!
        XCTAssertEqual([c.buttons, c.hints, c.checks], [1500, 10, 10]); XCTAssertEqual(c.usd, "$5.99")
        XCTAssertTrue(c.entitlements.contains(Entitlement.seasonalHome) && c.entitlements.contains(Entitlement.goldenSpool) && c.entitlements.contains(Entitlement.supporterRosette))
        XCTAssertEqual(Set(StoreCatalog.ids).count, 8)
    }

    func testDeliveryHappensOncePerTransaction() {
        var p = Profile()
        let r = p.deliver(product: StoreCatalog.prefix + "buttons.1500", transaction: "t1")
        XCTAssertTrue(r.delivered); XCTAssertEqual(p.buttons, 1500)
        XCTAssertFalse(p.deliver(product: StoreCatalog.prefix + "buttons.1500", transaction: "t1").delivered); XCTAssertEqual(p.buttons, 1500)
        XCTAssertTrue(p.deliver(product: StoreCatalog.prefix + "buttons.1500", transaction: "t2").delivered); XCTAssertEqual(p.buttons, 3000)
        XCTAssertFalse(p.deliver(product: "nope", transaction: "t3").delivered)
    }

    func testSupporterBundleGivesEverything() {
        var p = Profile()
        let r = p.deliver(product: StoreCatalog.prefix + "supporter", transaction: "s1")
        XCTAssertEqual([p.buttons, p.hints, p.checks], [1500, 15, 13])
        XCTAssertEqual(Set(r.entitlements), [Entitlement.goldenSpool, Entitlement.supporterRosette, Entitlement.seasonalHome])
        XCTAssertTrue(p.owns(Entitlement.seasonalHome))
    }

    func testRestoreBringsBackCosmeticsButNeverButtons() {
        var p = Profile()
        XCTAssertEqual(Set(p.restore(product: StoreCatalog.prefix + "supporter")), [Entitlement.goldenSpool, Entitlement.supporterRosette, Entitlement.seasonalHome])
        XCTAssertEqual([p.buttons, p.hints, p.checks], [0, 5, 3])
        XCTAssertTrue(p.restore(product: StoreCatalog.prefix + "supporter").isEmpty)         // nothing new the second time
        XCTAssertTrue(p.restore(product: StoreCatalog.prefix + "buttons.500").isEmpty)       // consumables never restore
        XCTAssertEqual(p.buttons, 0)
    }

    func testPurchasesSurviveSaveAndOldSavesStillLoad() throws {
        var p = Profile(); p.deliver(product: StoreCatalog.prefix + "pack.outfits", transaction: "o1")
        let back = try JSONDecoder().decode(Profile.self, from: JSONEncoder().encode(p)).sanitized()
        XCTAssertTrue(back.owns(Entitlement.outfits)); XCTAssertEqual(back.purchases.handled, ["o1"])
        // a save written before the store existed has no "store" key
        let old = try JSONEncoder().encode(Profile())
        var obj = try JSONSerialization.jsonObject(with: old) as! [String: Any]; obj["store"] = nil
        let loaded = try JSONDecoder().decode(Profile.self, from: JSONSerialization.data(withJSONObject: obj))
        XCTAssertNil(loaded.store); XCTAssertFalse(loaded.owns(Entitlement.outfits))
    }

    func testSanitizeDropsMadeUpEntitlements() {
        var p = Profile(); var r = StoreRecord(); r.entitlements = [Entitlement.outfits, "free-everything"]; p.store = r
        XCTAssertEqual(p.sanitized().purchases.entitlements, [Entitlement.outfits])
    }
}
