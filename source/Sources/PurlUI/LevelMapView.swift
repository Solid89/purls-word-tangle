#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// Where things sit on Kelly's level-page mockup. Everything is placed by its position on her 672 x 1432 picture and scaled with the
/// screen, so the page mirrors the mockup on a phone and stays in proportion on an iPad.
struct MapGeo {
    let screen: CGSize, safe: EdgeInsets
    static let canvasW: CGFloat = 672, canvasH: CGFloat = 1432
    var safeH: CGFloat { screen.height - safe.top - safe.bottom }
    var sw: CGFloat { min(screen.width, safeH * Self.canvasW / Self.canvasH) }
    var k: CGFloat { sw / Self.canvasW }
    var sh: CGFloat { Self.canvasH * k }
    var x0: CGFloat { (screen.width - sw) / 2 }
    var y0: CGFloat { screen.height - sh }                 // anchored to the bottom, so the felt bar meets the screen edge
    func rect(_ x0_: CGFloat, _ y0_: CGFloat, _ x1: CGFloat, _ y1: CGFloat) -> CGRect {
        CGRect(x: x0 + x0_ * k, y: y0 + y0_ * k, width: (x1 - x0_) * k, height: (y1 - y0_) * k)
    }
}

/// The knit behind the level page: Kelly's picture, with the same small stitches on every screen (`pointsPerPixel` never changes).
/// Where a screen is bigger than her picture the knit carries on past its edges (the big file is her picture with the stitches continued).
struct MapKnit: View {
    static let pointsPerPixel: CGFloat = 0.585
    static let size = CGSize(width: 2400, height: 2800)
    let screen: CGSize
    var body: some View {
        #if canImport(ImageIO)
        if let cg = PicCache.image("m-knit-big") {
            Image(decorative: cg, scale: 1).resizable().interpolation(.high)
                .frame(width: Self.size.width * Self.pointsPerPixel, height: Self.size.height * Self.pointsPerPixel)
                .position(x: screen.width / 2, y: screen.height / 2)
                .frame(width: screen.width, height: screen.height).clipped().accessibilityHidden(true)
        } else { Theme.deepTeal }
        #else
        Theme.deepTeal
        #endif
    }
}

/// The main level page: the page that opens when the player taps Play. The level path runs straight up the middle on a knitted ribbon
/// (Kelly's mockup), an event tile top left, the gear top right, the secret-message envelope and the worlds padlock on the right, the
/// felt icon bar along the bottom. Every word and number is live text.
struct LevelMapView: View {
    @Environment(AppModel.self) private var app
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    var flat = false                         // draw without the scroll view, for the Mac render test
    @State private var pulse = false

    /// The loose yarn, leaves and flowers: (picture, left, top, right, bottom) on the 672 x 1432 mockup.
    static let deco: [(String, CGFloat, CGFloat, CGFloat, CGFloat)] = [
        ("m-d1", 427, 0, 503, 66),
        ("m-d2", 626, 144, 666, 184),
        ("m-d4", 110, 289, 236, 477),
        ("m-d5", 60, 327, 146, 416),
        ("m-d6", 149, 399, 234, 483),
        ("m-d7", 10, 449, 131, 807),
        ("m-d8", 120, 561, 226, 655),
        ("m-d10", 145, 773, 230, 857),
        ("m-d11", 0, 904, 119, 1067),
        ("m-d12", 587, 926, 672, 1010),
        ("m-d13", 419, 1013, 544, 1227),
        ("m-d14", 130, 1204, 221, 1293),
        ("m-d15", 606, 1220, 658, 1271)
    ]

    private var world: Int {
        let p = app.profile
        for w in 0..<Profile.worlds where p.isOpen(world: w) && p.prog[w] < Profile.pathLevels { return w }
        return 0
    }

    var body: some View {
        GeometryReader { geo in
            let g = MapGeo(screen: geo.size, safe: geo.safeAreaInsets)
            ZStack(alignment: .topLeading) {
                MapKnit(screen: geo.size)
                ForEach(Array(Self.deco.enumerated()), id: \.offset) { _, d in piece(d.0, g.rect(d.1, d.2, d.3, d.4)) }
                path(g)
                Group {
                    piece("m-d3", g.rect(470, 162, 672, 576))                                  // needles and the padlock: the worlds
                    Button { app.go(.worlds) } label: { Color.clear }.frame(width: 150 * g.k, height: 150 * g.k)
                        .contentShape(Rectangle()).position(x: g.x0 + 552 * g.k, y: g.y0 + 392 * g.k)
                        .buttonStyle(SquashStyle()).accessibilityLabel(S.worlds)
                    button("m-d9", g.rect(429, 670, 661, 964), S.messages) { app.go(.messages) }   // the envelope: secret messages
                    button("m-e1", g.rect(0, 0, 376, 295), S.eventTitle) { app.go(.event) }
                    button("m-e2", g.rect(507, 12, 668, 176), S.settings) { app.go(.settings) }
                }
                bar(g)
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .topLeading)
        }
        .ignoresSafeArea()      // the reader then spans the whole screen, and its insets say where the safe area is
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }

    func piece(_ name: String, _ r: CGRect) -> some View {
        Pic(name, stretch: true).frame(width: r.width, height: r.height).position(x: r.midX, y: r.midY)
            .shadow(color: .black.opacity(0.35), radius: r.width * 0.02, y: r.width * 0.015).accessibilityHidden(true)
    }

    func button(_ name: String, _ r: CGRect, _ label: String, _ action: @escaping () -> Void) -> some View {
        Button(action: action) { Pic(name, stretch: true).frame(width: r.width, height: r.height)
            .shadow(color: .black.opacity(0.35), radius: r.width * 0.02, y: r.width * 0.015) }
            .buttonStyle(SquashStyle()).accessibilityLabel(label).position(x: r.midX, y: r.midY)
    }

    // MARK: the level path

    static let pitch: CGFloat = 158.2           // canvas pixels between one level and the next

    private func cellInfo(_ lv: Int) -> (can: Bool, stars: Int) {
        (app.profile.canPlay(world: world, level: lv), app.profile.rate[world][lv])
    }

    private var currentLevel: Int {
        for lv in 0..<Profile.levelsPerWorld { let c = cellInfo(lv); if c.can && c.stars == 0 && lv < Profile.pathLevels { return lv } }
        return Profile.pathLevels - 1
    }

    @ViewBuilder func path(_ g: MapGeo) -> some View {
        let pitch = Self.pitch * g.k
        let n = Profile.levelsPerWorld
        let barTop = g.y0 + 1214 * g.k
        let topPad = g.y0 + 380 * g.k
        let under: CGFloat = 26 * g.k                // the ribbon runs a little under the felt bar, as in the mockup
        let bottomPad = under
        let total = topPad + CGFloat(n) * pitch + bottomPad
        let content = ZStack(alignment: .topLeading) {
            ribbon(g, height: total)
            centreLine(g, height: total)
            ForEach(0..<n, id: \.self) { lv in
                node(lv, g).position(x: g.x0 + 333.5 * g.k, y: total - bottomPad - (CGFloat(lv) + 0.5) * pitch).id(lv)
            }
        }
        .frame(width: g.screen.width, height: total, alignment: .topLeading)
        if flat {
            content.offset(y: barTop + under - total).frame(width: g.screen.width, height: barTop + under, alignment: .topLeading).clipped()
        } else {
            ScrollViewReader { proxy in
                ScrollView(showsIndicators: false) { content }
                    .frame(width: g.screen.width, height: barTop + under)
                    .onAppear { proxy.scrollTo(currentLevel, anchor: UnitPoint(x: 0.5, y: 0.6)) }
            }
            .frame(width: g.screen.width, height: barTop + under, alignment: .top).position(x: g.screen.width / 2, y: (barTop + under) / 2)
        }
    }

    /// Kelly's knitted ribbon, repeated to any length.
    func ribbon(_ g: MapGeo, height: CGFloat) -> some View {
        let tileH = 236 * g.k
        let count = Int(ceil(height / tileH)) + 1
        return VStack(spacing: 0) {
            ForEach(0..<count, id: \.self) { _ in Pic("m-strip", stretch: true).frame(width: 182 * g.k, height: tileH) }
        }
        .frame(width: 182 * g.k, height: height, alignment: .top).clipped()
        .shadow(color: .black.opacity(0.35), radius: 6 * g.k, y: 3 * g.k)
        .position(x: g.x0 + 337 * g.k, y: height / 2)
        .accessibilityHidden(true)
    }

    /// The orange running stitch down the middle of the ribbon, between the level buttons.
    func centreLine(_ g: MapGeo, height: CGFloat) -> some View {
        Path { p in p.move(to: CGPoint(x: g.x0 + 337 * g.k, y: 0)); p.addLine(to: CGPoint(x: g.x0 + 337 * g.k, y: height)) }
            .stroke(Color(red: 0.91, green: 0.38, blue: 0.2), style: StrokeStyle(lineWidth: 3.5 * g.k, lineCap: .round, dash: [7 * g.k, 9 * g.k]))
            .accessibilityHidden(true)
    }

    /// One level button. The kind is clear from its shape as well as its colour: a number and stars to play or replay, a padlock when
    /// closed, a gift and its star price for a bonus level.
    func node(_ lv: Int, _ g: MapGeo) -> some View {
        let c = cellInfo(lv), bonus = lv >= Profile.pathLevels
        let here = c.can && c.stars == 0 && lv == currentLevel
        let d = 122 * g.k
        return Button { if c.can { app.go(.play(world, lv)) } } label: {
            ZStack {
                Pic("m-circle", stretch: true).frame(width: d, height: d)
                    .saturation(c.can ? 1 : 0.15).brightness(c.can ? 0 : -0.28)
                if here {
                    Circle().stroke(Color(red: 0.99, green: 0.78, blue: 0.3), style: StrokeStyle(lineWidth: 4 * g.k, dash: [9 * g.k, 7 * g.k]))
                        .frame(width: d * 1.16, height: d * 1.16).scaleEffect(pulse && !reduceMotion ? 1.08 : 1)
                        .onAppear { withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { pulse = true } }
                }
                if c.can {
                    VStack(spacing: 2 * g.k) {
                        if bonus { Image(systemName: "gift.fill").font(.system(size: 34 * g.k, weight: .heavy)) }
                        else { Text("\(lv + 1)").font(.system(size: 50 * g.k, weight: .heavy, design: .rounded)) }
                        HStack(spacing: 1 * g.k) { ForEach(0..<3, id: \.self) { i in StarPic(on: i < min(c.stars, 3), size: 22 * g.k) } }
                    }
                    .foregroundStyle(Theme.cream).shadow(color: Color(red: 0.35, green: 0.08, blue: 0.04).opacity(0.6), radius: 0, y: 2 * g.k)
                } else {
                    VStack(spacing: 2 * g.k) {
                        Image(systemName: "lock.fill").font(.system(size: 40 * g.k, weight: .heavy))
                        Text(bonus ? "\(Profile.starsNeeded[lv - Profile.pathLevels])★" : "\(lv + 1)").font(.system(size: 26 * g.k, weight: .heavy, design: .rounded))
                    }
                    .foregroundStyle(Theme.cream.opacity(0.9)).shadow(color: .black.opacity(0.6), radius: 1, y: 1)
                }
            }
            .frame(width: d * 1.2, height: d * 1.2)
        }
        .buttonStyle(SquashStyle()).disabled(!c.can)
        .accessibilityLabel(c.can ? "\(S.level(lv + 1)), \(S.starsOf(min(c.stars, 3)))" : "\(S.level(lv + 1)), \(S.locked)")
    }

    // MARK: the felt icon bar

    func bar(_ g: MapGeo) -> some View {
        let r = g.rect(0, 1214, 672, 1432)
        let items: [(String, String, String, () -> Void)] = [
            (S.home, "house.fill", "icon-home", { app.go(.home) }),
            (S.daily, "calendar", "nav-calendar", { app.go(.daily) }),
            (S.store, "cart.fill", "nav-cart", { app.go(.store) }),
            (S.achievements, "rosette", "nav-trophy", { app.go(.achievements) }),
        ]
        return ZStack(alignment: .topLeading) {
            Pic("m-bar", stretch: true).frame(width: r.width, height: r.height).position(x: r.midX, y: r.midY)
                .shadow(color: .black.opacity(0.4), radius: 6 * g.k, y: -3 * g.k).accessibilityHidden(true)
            ForEach(Array(items.enumerated()), id: \.offset) { i, it in
                Button(action: it.3) {
                    VStack(spacing: 2 * g.k) {
                        Pic(it.2) { Image(systemName: it.1).font(.system(size: 44 * g.k, weight: .bold)).foregroundStyle(Theme.cream) }.frame(width: 62 * g.k, height: 62 * g.k)
                        Text(it.0).font(.system(size: 24 * g.k, weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream)
                            .lineLimit(1).minimumScaleFactor(0.6).shadow(color: .black.opacity(0.5), radius: 1, y: 1)
                    }
                    .frame(width: 112 * g.k)
                    .overlay(alignment: .topTrailing) { if i == 3 { ClaimBadge(count: app.profile.claimable.count) } }
                }
                .buttonStyle(SquashStyle()).accessibilityLabel(it.0)
                .position(x: g.x0 + (248 + CGFloat(i) * 112) * g.k, y: g.y0 + 1322 * g.k)
            }
        }
    }
}
#endif
