#if canImport(SwiftUI) && canImport(StoreKit)
import SwiftUI
import StoreKit
import Observation
import PurlCore

/// StoreKit 2 wiring. All it does is ask Apple, then tell the profile "this transaction bought this product";
/// what a product is worth lives in PurlCore (`StoreCatalog`, `Profile.deliver`) where it is tested.
/// Purchases are delivered once per transaction id, then finished. No ads, no subscriptions, no account.
@Observable
public final class StoreManager {
    public enum Phase: Equatable { case loading, ready, unavailable }
    public var phase: Phase = .loading
    public var busy = false
    public var notice: String?                    // a short plain message for the player (cancelled, pending, restored, ...)
    public var delivered: PurchaseResult?         // set after a purchase lands, to show the success popup
    public var deliveredName = ""
    @ObservationIgnored private(set) var products: [String: Product] = [:]
    @ObservationIgnored private var listener: Task<Void, Never>?
    @ObservationIgnored private weak var app: AppModel?

    init(app: AppModel) { self.app = app }

    /// Load products and start listening for purchases that finish outside the store screen (ask-to-buy, interrupted).
    @MainActor public func start() {
        if listener == nil {
            listener = Task { [weak self] in
                for await update in StoreKit.Transaction.updates { await self?.handle(update) }
            }
        }
        Task { await load() }
    }

    @MainActor func load() async {
        phase = .loading
        do {
            let found = try await Product.products(for: StoreCatalog.ids)
            products = Dictionary(uniqueKeysWithValues: found.map { ($0.id, $0) })
            phase = products.isEmpty ? .unavailable : .ready
        } catch { phase = .unavailable }
    }

    /// The price to show: Apple's own local price when we have it, the listed US price otherwise.
    func price(_ p: StoreProduct) -> String { products[p.id]?.displayPrice ?? p.usd }
    func canBuy(_ p: StoreProduct) -> Bool { products[p.id] != nil && !busy }

    @MainActor func buy(_ p: StoreProduct) async {
        guard let product = products[p.id], !busy else { return }
        busy = true; defer { busy = false }
        do {
            switch try await product.purchase() {
            case .success(let v): await handle(v)
            case .userCancelled: break
            case .pending: notice = S.storePending
            @unknown default: break
            }
        } catch { notice = S.storeFailed }
    }

    @MainActor func handle(_ v: VerificationResult<StoreKit.Transaction>) async {
        guard case .verified(let t) = v else { notice = S.storeUnverified; return }
        var result = PurchaseResult(delivered: false)
        app?.update { result = $0.deliver(product: t.productID, transaction: String(t.id)) }
        await t.finish()                                   // only after the profile has it (and has been saved)
        if result.delivered { delivered = result; deliveredName = StoreCatalog.product(t.productID)?.name ?? "" }
    }

    /// Restore Purchases: cosmetics and bundles' badges come back. Buttons, hints and checks are delivered once, at purchase.
    @MainActor func restore() async {
        busy = true; defer { busy = false }
        do { try await AppStore.sync() } catch { notice = S.storeFailed; return }
        var fresh: [String] = []
        for await v in StoreKit.Transaction.currentEntitlements {
            if case .verified(let t) = v { app?.update { fresh += $0.restore(product: t.productID) } }
        }
        notice = fresh.isEmpty ? S.storeRestoredNothing : S.storeRestored
    }
}
#endif
