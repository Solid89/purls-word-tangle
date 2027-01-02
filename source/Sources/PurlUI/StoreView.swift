#if canImport(SwiftUI) && canImport(StoreKit)
import SwiftUI
import PurlCore

/// The real-money store. Separate from the button shop where Purl's home is decorated.
struct StoreView: View {
    @Environment(AppModel.self) private var app

    private var groups: [(String, [StoreProduct])] {
        let all = StoreCatalog.all
        return [(S.storeButtons, all.filter { $0.buttons > 0 && $0.kind == .consumable }),
                (S.storeHelp, all.filter { $0.id.hasSuffix("hintscheck.10") }),
                (S.storeBundles, all.filter { $0.id.hasSuffix("starter") || $0.id.hasSuffix("supporter") }),
                (S.storeCosmetics, all.filter { $0.id.contains("pack.") })]
    }

    var body: some View {
        let shop = app.shop
        ZStack {
            Theme.teal.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    Text(S.storeFree).font(.system(.subheadline, design: .rounded, weight: .semibold)).foregroundStyle(Theme.cream)
                    RoomDoor()
                    if shop.phase == .unavailable {
                        StitchedCard { Text(S.storeUnavailable).font(.system(.subheadline, design: .rounded)).foregroundStyle(Theme.ink) }
                    }
                    ForEach(groups, id: \.0) { title, items in
                        Text(title).font(.system(.title3, design: .rounded, weight: .heavy)).foregroundStyle(Theme.cream)
                        ForEach(items) { row($0, shop) }
                    }
                    Button { Task { await shop.restore() } } label: { Label(S.restore, systemImage: "arrow.clockwise") .frame(maxWidth: .infinity, minHeight: 44) }
                        .buttonStyle(.bordered).tint(Theme.cream).disabled(shop.busy)
                    Text(S.storeTerms).font(.system(.footnote, design: .rounded)).foregroundStyle(Theme.cream.opacity(0.85))
                }
                .padding(16)
            }
        }
        .purlScreen(S.store)
        .task { app.shop.start() }
        .alert(S.storeThanks, isPresented: Binding(get: { shop.delivered != nil }, set: { if !$0 { shop.delivered = nil } })) {
            Button(S.ok) { shop.delivered = nil }
        } message: { Text(thanks(shop)) }
        .alert(shop.notice ?? "", isPresented: Binding(get: { shop.notice != nil }, set: { if !$0 { shop.notice = nil } })) { Button(S.ok) { shop.notice = nil } }
    }

    func thanks(_ shop: StoreManager) -> String {
        guard let d = shop.delivered else { return "" }
        var parts: [String] = []
        if d.buttons > 0 { parts.append("\(d.buttons) \(S.buttonsWord)") }
        if d.hints > 0 { parts.append("\(d.hints) \(S.hintsWord)") }
        if d.checks > 0 { parts.append("\(d.checks) \(S.checksWord)") }
        if !d.entitlements.isEmpty { parts.append(S.storeUnlocked) }
        return shop.deliveredName + (parts.isEmpty ? "" : ": " + parts.joined(separator: ", "))
    }

    func row(_ p: StoreProduct, _ shop: StoreManager) -> some View {
        let owned = p.kind == .oneTime && !p.entitlements.isEmpty && p.entitlements.allSatisfy { app.profile.owns($0) }
        return StitchedCard {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(p.name).font(.system(.headline, design: .rounded, weight: .heavy))
                    Text(p.blurb).font(.system(.footnote, design: .rounded))
                }
                Spacer()
                if owned { Label(S.storeOwned, systemImage: "checkmark.seal.fill").font(.system(.subheadline, design: .rounded, weight: .bold)) }
                else {
                    Button { Task { await shop.buy(p) } } label: { Text(shop.price(p)).font(.system(.headline, design: .rounded, weight: .heavy)).frame(minWidth: 70, minHeight: 36) }
                        .buttonStyle(.borderedProminent).tint(Theme.stitch).disabled(!shop.canBuy(p))
                        .accessibilityLabel("\(S.storeBuy) \(p.name), \(shop.price(p))")
                }
            }
            .foregroundStyle(Theme.ink)
        }
    }
}

/// The way into Purl's home, where the buttons she earns are spent.
struct RoomDoor: View {
    @Environment(AppModel.self) private var app
    var body: some View {
        Button { app.go(.home) } label: {
            StitchedCard {
                HStack(spacing: 12) {
                    Pic("badge-home").frame(width: 52, height: 52).accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(S.homeTitle).font(.system(.headline, design: .rounded, weight: .heavy))
                        Text(S.homeDoor).font(.system(.footnote, design: .rounded))
                    }
                    Spacer()
                    Image(systemName: "chevron.right").font(.headline).accessibilityHidden(true)
                }
                .foregroundStyle(Theme.ink)
            }
        }
        .buttonStyle(SquashStyle())
    }
}
#endif
