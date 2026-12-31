import Foundation

// The real-money store (Kelly's lineup, Dec 27, 2026; policies approved Dec 28). All purchases are one-time,
// optional, and never gate existing content. This file is pure data and rules, so it is testable without StoreKit;
// the StoreKit 2 wiring lives in PurlUI and only reports "this transaction bought this product".

public struct StoreProduct: Equatable, Sendable, Identifiable {
    public enum Kind: Sendable { case consumable, oneTime }
    public let id: String                 // the App Store product identifier (Alfred mirrors these in the StoreKit config)
    public let name: String
    public let blurb: String
    public let kind: Kind
    public let usd: String                // the listed US price; the store shows the local price from StoreKit
    public let buttons: Int
    public let hints: Int
    public let checks: Int
    public let entitlements: [String]     // cosmetics and badges that Restore Purchases brings back
}

public enum Entitlement {
    public static let seasonalHome = "seasonal-home"
    public static let outfits = "purl-outfits"
    public static let goldenSpool = "golden-spool"
    public static let supporterRosette = "supporter-rosette"
}

public enum StoreCatalog {
    public static let prefix = "com.gettribune.purl."
    public static let all: [StoreProduct] = [
        .init(id: prefix + "buttons.500", name: "500 Buttons", blurb: "A little pile of buttons.", kind: .consumable, usd: "$0.99", buttons: 500, hints: 0, checks: 0, entitlements: []),
        .init(id: prefix + "buttons.1500", name: "1,500 Buttons", blurb: "A good handful.", kind: .consumable, usd: "$2.99", buttons: 1500, hints: 0, checks: 0, entitlements: []),
        .init(id: prefix + "buttons.4000", name: "4,000 Buttons", blurb: "A whole button jar.", kind: .consumable, usd: "$5.99", buttons: 4000, hints: 0, checks: 0, entitlements: []),
        .init(id: prefix + "hintscheck.10", name: "10 Hints + 10 Checks", blurb: "Extra help when a puzzle fights back.", kind: .consumable, usd: "$1.99", buttons: 0, hints: 10, checks: 10, entitlements: []),
        .init(id: prefix + "starter", name: "Starter Bundle", blurb: "1,000 buttons, 5 hints and 5 checks.", kind: .oneTime, usd: "$2.99", buttons: 1000, hints: 5, checks: 5, entitlements: []),
        .init(id: prefix + "pack.seasonalhome", name: "Seasonal Home", blurb: "New seasonal art for Purl's home.", kind: .oneTime, usd: "$1.99", buttons: 0, hints: 0, checks: 0, entitlements: [Entitlement.seasonalHome]),
        .init(id: prefix + "pack.outfits", name: "Purl Outfits", blurb: "New outfits for Purl.", kind: .oneTime, usd: "$1.99", buttons: 0, hints: 0, checks: 0, entitlements: [Entitlement.outfits]),
        .init(id: prefix + "supporter", name: "Cozy Supporter Bundle", blurb: "A golden spool, a supporter rosette, 1,500 buttons, 10 hints, 10 checks and the Seasonal Home pack.", kind: .oneTime, usd: "$5.99", buttons: 1500, hints: 10, checks: 10,
              entitlements: [Entitlement.goldenSpool, Entitlement.supporterRosette, Entitlement.seasonalHome]),
    ]
    public static var ids: [String] { all.map(\.id) }
    public static func product(_ id: String) -> StoreProduct? { all.first { $0.id == id } }
}

/// What a player has bought, saved with the profile. Optional on the profile so older saves still load.
public struct StoreRecord: Codable, Equatable, Sendable {
    public var entitlements: [String] = []
    public var handled: [String] = []      // transaction ids already delivered (the last 200), so nothing pays twice
    public init() {}
}

public struct PurchaseResult: Equatable, Sendable {
    public var delivered: Bool             // false when this transaction was already delivered
    public var buttons = 0, hints = 0, checks = 0
    public var entitlements: [String] = []   // newly unlocked cosmetics and badges
    public init(delivered: Bool) { self.delivered = delivered }
}

public extension Profile {
    var purchases: StoreRecord { get { store ?? StoreRecord() } set { store = newValue } }
    func owns(_ entitlement: String) -> Bool { purchases.entitlements.contains(entitlement) }

    /// Deliver a live purchase: once per transaction id. Consumable parts and cosmetics both arrive now.
    @discardableResult
    mutating func deliver(product id: String, transaction tx: String) -> PurchaseResult {
        guard let p = StoreCatalog.product(id), !tx.isEmpty, !purchases.handled.contains(tx) else { return PurchaseResult(delivered: false) }
        var r = PurchaseResult(delivered: true)
        buttons += p.buttons; hints += p.hints; checks += p.checks
        r.buttons = p.buttons; r.hints = p.hints; r.checks = p.checks
        r.entitlements = unlock(p.entitlements)
        var rec = purchases
        rec.handled = Array((rec.handled + [tx]).suffix(200))
        purchases = rec
        return r
    }

    /// Restore Purchases: brings back cosmetics and badges only. Buttons, hints and checks are delivered once, at purchase.
    @discardableResult
    mutating func restore(product id: String) -> [String] {
        guard let p = StoreCatalog.product(id), p.kind == .oneTime else { return [] }
        return unlock(p.entitlements)
    }

    private mutating func unlock(_ list: [String]) -> [String] {
        var rec = purchases, fresh: [String] = []
        for e in list where !rec.entitlements.contains(e) { rec.entitlements.append(e); fresh.append(e) }
        purchases = rec
        return fresh
    }
}
