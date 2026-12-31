#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// Purl's home: a room with three shelves of spaces, the collectibles you own, the hung Secret Messages,
/// and her button shop. Tap a collectible, then a space, to put it there; tap a placed one to pick it up again.
struct HomeView: View {
    @Environment(AppModel.self) private var app
    @State private var room = 0
    @State private var picked: Int?
    @State private var shopOpen = false
    private let content = Content.shared
    private let per = Profile.spacesPerRoom
    /// `flat` draws the content without its scroll view, for the Mac render test (scroll views draw blank there).
    let flat: Bool
    init(flat: Bool = false) { self.flat = flat }
    static let hoopArt = ["hoop-flower", "hoop-heart", "hoop-paw", "hoop-star", "hoop-blank"]

    var body: some View {
        ZStack {
            Color(red: 0.55, green: 0.36, blue: 0.22).ignoresSafeArea()
            if flat { page } else { ScrollView { page } }
        }
        .safeAreaInset(edge: .bottom) { iconBar }
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }

    /// The whole screen's content, apart from its scroll view (so the Mac render test can draw it in full).
    var page: some View {
        VStack(spacing: 14) {
            topBar
            roomPicker
            wall
            moonCorner
            floor
            tray
            hoops
            shop
        }
        .padding(12)
        .frame(maxWidth: 760)
    }

    /// Icon-only buttons along the bottom: World Map, Awards, Daily, Store (no Home button here: you are home).
    var iconBar: some View {
        HStack(spacing: 22) {
            RoundNav(art: "nav-pin", symbol: "map.fill", label: S.map, size: 54) { app.go(.map) }
            RoundNav(art: "nav-trophy", symbol: "trophy.fill", label: S.achievements, size: 54) { app.go(.achievements) }
            RoundNav(art: "nav-calendar", symbol: "calendar", label: S.daily, size: 54) { app.go(.daily) }
            RoundNav(art: "nav-cart", symbol: "cart.fill", label: S.store, size: 54) { app.go(.store) }
        }
        .padding(.vertical, 8).frame(maxWidth: .infinity)
        .background(Color(red: 0.55, green: 0.36, blue: 0.22))
    }

    var topBar: some View {
        HStack {
            TitlePlacard(title: S.homeTitle, badge: "badge-home")
            ButtonsBalance(count: app.profile.buttons)
            RoundNav(art: "nav-gear", symbol: "gearshape.fill", label: S.settings, size: 44) { app.go(.settings) }
        }
        .foregroundStyle(Theme.cream)
    }

    var roomPicker: some View {
        HStack(spacing: 8) {
            ForEach(0..<Profile.homeRooms, id: \.self) { r in
                Button { room = r } label: {
                    Text("\(S.room) \(r + 1)").font(.system(.subheadline, design: .rounded, weight: .heavy)).frame(maxWidth: .infinity, minHeight: 40)
                        .background(RoundedRectangle(cornerRadius: 12).fill(room == r ? Theme.stitch : Theme.deepTeal))
                        .foregroundStyle(Theme.cream)
                        .overlay(alignment: .bottom) { if room == r { Capsule().fill(Theme.cream).frame(width: 18, height: 3).offset(y: -4) } }   // the picked room has a mark too
                }
                .buttonStyle(SquashStyle()).accessibilityLabel("\(S.room) \(r + 1)" + (room == r ? ", \(S.shown)" : ""))
            }
        }
    }

    var wall: some View {
        let cols = Array(repeating: GridItem(.flexible(), spacing: 8), count: 5)
        return StitchedCard(fill: Color(red: 0.78, green: 0.58, blue: 0.38), pad: 10) {
            LazyVGrid(columns: cols, spacing: 8) {
                ForEach(room * per..<(room + 1) * per, id: \.self) { slot in space(slot) }
            }
        }
    }

    /// The two extra spaces that Moonlight opens; they are not shown until the player owns it.
    @ViewBuilder var moonCorner: some View {
        if app.profile.hasMoonlight {
            VStack(spacing: 6) {
                Text(S.moonCorner).font(.system(.subheadline, design: .rounded, weight: .heavy)).foregroundStyle(Theme.cream)
                HStack(spacing: 8) {
                    ForEach(Profile.moonlightSpaces, id: \.self) { slot in space(slot).frame(maxWidth: 80) }
                }
            }
            .frame(maxWidth: .infinity).padding(.horizontal, 64).padding(.top, 40).padding(.bottom, 22)
            .background(Pic("moon-placard", stretch: true) { Color(red: 0.30, green: 0.36, blue: 0.62).clipShape(RoundedRectangle(cornerRadius: 16)) })
            .overlay(alignment: .leading) { Pic("moon-curtain").frame(width: 46, height: 78).offset(x: -4, y: 4).accessibilityHidden(true) }
            .overlay(alignment: .trailing) { Pic("moon-curtain").frame(width: 46, height: 78).scaleEffect(x: -1).offset(x: 4, y: 4).accessibilityHidden(true) }
            .overlay(alignment: .top) { Pic("moon-lantern").frame(width: 34, height: 44).offset(x: 70, y: -14).accessibilityHidden(true) }
        }
    }

    func space(_ slot: Int) -> some View {
        let c = app.profile.placed[slot]
        return Button { tapSpace(slot) } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 10).fill(Theme.cream.opacity(0.55))
                RoundedRectangle(cornerRadius: 10).stroke(picked != nil && c == nil ? Theme.stitch : Theme.ink.opacity(0.35), style: StrokeStyle(lineWidth: picked != nil ? 3 : 1.5, dash: [5, 3]))
                if let c { Collectible(index: c, size: 40) } else { Image(systemName: "plus").foregroundStyle(Theme.ink.opacity(0.4)) }
            }
            .aspectRatio(1, contentMode: .fit)
        }
        .buttonStyle(SquashStyle())
        .accessibilityLabel((slot >= Profile.homeSpaces ? "\(S.moonCorner) \(slot - Profile.homeSpaces + 1): " : "\(S.space) \(slot % per + 1): ") + (c.map { content.collectibles[$0].name } ?? S.empty))
    }

    func tapSpace(_ slot: Int) {
        if let p = picked {
            app.update { _ = $0.place(p, in: slot) }; app.sfx(.put); picked = nil
        } else if let c = app.profile.placed[slot] {
            picked = c                   // pick it up; the next space tapped takes it, the same space puts it back
        }
    }

    var floor: some View {
        ZStack {
            Pic("home-room", stretch: true) { RoundedRectangle(cornerRadius: 24).fill(Color(red: 0.72, green: 0.48, blue: 0.28)) }
            if PicCache.has("purl-rug") {
                HStack(alignment: .bottom) {
                    Pic("shelf-unit").frame(width: 78).padding(.trailing, 6)
                    if PicCache.has("pose-basket") { PurlPose("basket", height: 150).frame(maxWidth: 240) }
                    else { Pic("purl-rug").frame(maxWidth: 240) }
                    Pic("pouf-yellow").frame(width: 70).padding(.leading, 4)
                }
                .padding(.horizontal, 12).padding(.top, 70).padding(.bottom, 12)
            } else {
                Ellipse().fill(Color(red: 0.60, green: 0.40, blue: 0.70)).frame(height: 70).offset(y: 34)
                Ellipse().stroke(Theme.cream, style: StrokeStyle(lineWidth: 3, dash: [8, 5])).frame(width: 190, height: 52).offset(y: 34)
                PurlStandIn().scaleEffect(0.9).offset(y: -6)
            }
        }
        .frame(height: 230)
        .accessibilityElement(children: .ignore).accessibilityLabel(S.purlAtHome)
    }

    var tray: some View {
        StitchedCard(pad: 10) {
            VStack(alignment: .leading, spacing: 8) {
                Text(S.trayTitle).font(.system(.headline, design: .rounded, weight: .heavy))
                if app.profile.owned.isEmpty {
                    Text(S.trayEmpty).font(.system(.footnote, design: .rounded))
                } else {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(app.profile.owned, id: \.self) { c in
                                let on = picked == c, shelved = app.profile.placed.values.contains(c)
                                Button { picked = on ? nil : c } label: {
                                    VStack(spacing: 2) {
                                        Collectible(index: c, size: 44)
                                        Text(content.collectibles[c].name).font(.system(size: 10, weight: .semibold, design: .rounded)).lineLimit(1)
                                        if shelved { Image(systemName: "checkmark").font(.system(size: 9, weight: .bold)) }   // already on a shelf
                                    }
                                    .frame(width: 70).padding(4)
                                    .background(RoundedRectangle(cornerRadius: 10).stroke(on ? Theme.stitch : .clear, lineWidth: 3))
                                }
                                .buttonStyle(SquashStyle())
                                .accessibilityLabel(content.collectibles[c].name + (shelved ? ", on a shelf" : "") + (on ? ", picked up" : ""))
                            }
                        }
                    }
                    if picked != nil { Text(S.pickSpace).font(.system(.footnote, design: .rounded, weight: .semibold)).foregroundStyle(Theme.stitch) }
                }
            }
            .foregroundStyle(Theme.ink)
        }
    }

    var hoops: some View {
        StitchedCard(pad: 10) {
            VStack(alignment: .leading, spacing: 8) {
                Text(S.hangWall).font(.system(.headline, design: .rounded, weight: .heavy))
                if app.profile.hung.isEmpty { Text(S.hoopsEmpty).font(.system(.footnote, design: .rounded)) }
                else {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(app.profile.hung, id: \.self) { m in
                                VStack(spacing: 2) {
                                    Pic(Self.hoopArt[m % Self.hoopArt.count]) { Image(systemName: "circle.dashed").font(.system(size: 34)).foregroundStyle(Theme.stitch) }
                                        .frame(width: 52, height: 56)
                                    Text(content.messages[m].title).font(.system(size: 10, weight: .semibold, design: .rounded)).lineLimit(2).multilineTextAlignment(.center)
                                }
                                .frame(width: 76)
                            }
                        }
                    }
                }
            }
            .foregroundStyle(Theme.ink)
        }
    }

    /// Purl's button shop: decorations for buttons. Separate from the real-money Store.
    var shop: some View {
        let items = content.economy.shopSteps.compactMap { s -> (Int, Int)? in s.count == 2 ? (s[0], s[1]) : nil }
        return StitchedCard(pad: 10) {
            VStack(alignment: .leading, spacing: 8) {
                Text(S.shopTitle).font(.system(.headline, design: .rounded, weight: .heavy))
                ForEach(items, id: \.0) { c, price in
                    let owned = app.profile.owned.contains(c), can = app.profile.buttons >= price
                    HStack(spacing: 10) {
                        Collectible(index: c, size: 36)
                        Text(content.collectibles[c].name).font(.system(.subheadline, design: .rounded, weight: .bold))
                        Spacer()
                        if owned { Label(S.storeOwned, systemImage: "checkmark.seal.fill").font(.system(.footnote, design: .rounded, weight: .bold)) }
                        else {
                            Button { buy(c) } label: {
                                Label("\(price)", systemImage: can ? "circle.grid.2x2.fill" : "lock.fill").font(.system(.subheadline, design: .rounded, weight: .heavy))
                                    .padding(.horizontal, 12).frame(minHeight: 36)
                                    .background(Capsule().fill(can ? Theme.stitch : Theme.deepTeal)).foregroundStyle(Theme.cream)
                            }
                            .buttonStyle(SquashStyle()).disabled(!can)
                            .accessibilityLabel("\(S.buy) \(content.collectibles[c].name), \(price) \(S.buttonsWord)" + (can ? "" : ", \(S.notEnough)"))
                        }
                    }
                }
            }
            .foregroundStyle(Theme.ink)
        }
    }

    func buy(_ c: Int) {
        var ok = false
        app.update { ok = $0.buyDecoration(c, steps: content.economy.shopSteps) }
        app.sfx(ok ? .coin : .no)
    }
}

/// A collectible's art from the catalog (`c-<id>`), or a drawn stand-in until it arrives.
struct Collectible: View {
    let index: Int, size: CGFloat
    var body: some View {
        let id = Content.shared.collectibles[index].id
        Pic("c-" + id) {        // Kelly's felt collectible from the package; else the app's asset catalog; else a gold letter
            ArtImage(name: "c-" + id) {
                ZStack {
                    Circle().fill(Theme.gold)
                    Text(String(Content.shared.collectibles[index].name.prefix(1))).font(.system(size: size * 0.5, weight: .heavy, design: .rounded)).foregroundStyle(Theme.ink)
                }
            }
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}
#endif
