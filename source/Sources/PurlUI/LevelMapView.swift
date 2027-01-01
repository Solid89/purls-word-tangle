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
    /// How far the change after a win has played: 0 the page as it was, 1 the number leaves, 2 the paw is stamped in, 3 the next lock
    /// shakes, 4 it opens and its circle turns coral, 5 the lock drops away, 6 the number pops in. Afterwards `app.justWon` is nil.
    @State var step = 0
    @State private var giggled: [Int: Date] = [:]      // when a locked or finished level was last tapped (it giggles, nothing else happens)

    /// The loose yarn, leaves and flowers: (picture, left, top, right, bottom) on the 672 x 1432 mockup.
    static let deco: [(String, CGFloat, CGFloat, CGFloat, CGFloat)] = [
        ("m-d1", 427, 0, 503, 66),
        ("m-d2", 626, 144, 666, 184),
        ("m-d4", 110, 289, 236, 477),
        ("m-d5", 60, 327, 146, 416),
        ("m-d6", 149, 399, 234, 483),
        ("m-d7", 10, 449, 131, 807),
        ("m-d8", 120, 561, 226, 655),
        ("m-d9b", 512, 678, 596, 760),
        ("m-d10", 145, 773, 230, 857),
        ("m-d11", 0, 904, 119, 1067),
        ("m-d12", 587, 926, 672, 1010),
        ("m-d13", 419, 1013, 544, 1227),
        ("m-d14", 130, 1204, 221, 1293),
        ("m-d15", 606, 1220, 658, 1271)
    ]

    @State private var goalsOpen = false
    @State private var goalsBefore: DayGoals?            // set when a win brought the clipboard up
    @State private var waiting: (@MainActor () -> Void)?            // the next level's unlocking, held until the clipboard is put away
    @State var calendarOpen = false          // the calendar's two cards
    @State var awardsOpen = false            // the awards folder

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
                piece("m-d3b", g.rect(470, 162, 672, 576))                                    // needles, yarn and leaves round the tile
                secretTile(g)
                button("m-e1", g.rect(0, 0, 376, 295), S.eventTitle) { app.go(.event) }
                button("m-e2", g.rect(507, 12, 668, 176), S.settings) { app.go(.settings) }
                bar(g)
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .topLeading)
        }
        .overlay { if goalsOpen { GoalsCard(before: goalsBefore, daily: { goalsOpen = false; app.go(app.dailyRoute) }, close: putAway) } }
        .overlay { if calendarOpen { CalendarCards { calendarOpen = false; app.home() } } }      // always back to this page, wherever the calendar was opened from
        .overlay { if awardsOpen { AwardsFolder { awardsOpen = false; app.home() } } }
        .ignoresSafeArea()      // the reader then spans the whole screen, and its insets say where the safe area is
        #if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        #endif
    }

    /// The secret-message level (top right): a padlock with the number of levels still to finish before it opens. When it opens, the
    /// envelope takes its place and can be tapped; finishing the message brings the padlock and a new countdown back.
    @ViewBuilder func secretTile(_ g: MapGeo) -> some View {
        let st = app.profile.secretStatus(world: world)
        if let st, st.left == 0 {
            button("m-d9", g.rect(429, 670, 661, 964), S.messages, giggle: true) { app.go(.secret(st.index)) }
        } else {
            let r = g.rect(474, 316, 632, 470)
            ZStack {
                piece("m-lock-tile", r)
                if let st {
                    Text("\(st.left)").font(.system(size: 40 * g.k, weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream)
                        .frame(width: 58 * g.k, height: 58 * g.k).background(Circle().fill(Color(red: 0.89, green: 0.33, blue: 0.22)))
                        .overlay(Circle().stroke(Theme.cream.opacity(0.9), style: StrokeStyle(lineWidth: 2.5 * g.k, dash: [5 * g.k, 4 * g.k])).padding(4 * g.k))
                        .position(x: r.maxX - 14 * g.k, y: r.maxY - 14 * g.k)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(st.map { "\(S.messages): \($0.left)" } ?? S.messages)
        }
    }

    func piece(_ name: String, _ r: CGRect) -> some View {
        Pic(name, stretch: true).frame(width: r.width, height: r.height).feltShadow(r.width / 120).position(x: r.midX, y: r.midY)
            .accessibilityHidden(true)
    }

    func button(_ name: String, _ r: CGRect, _ label: String, giggle: Bool = false, _ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            GiggleView(active: giggle && !reduceMotion) {
                Pic(name, stretch: true).frame(width: r.width, height: r.height).feltShadow(r.width / 120)
            }
        }
            .buttonStyle(SquashStyle()).accessibilityLabel(label).position(x: r.midX, y: r.midY)
    }

    // MARK: the level path

    static let pitch: CGFloat = 204           // canvas pixels between one level and the next

    /// The levels on this page: the twenty path levels, then a bonus level only once its stars have opened it.
    private var levels: [Int] {
        Array(0..<Profile.pathLevels) + (Profile.pathLevels..<Profile.levelsPerWorld).filter { app.profile.canPlay(world: world, level: $0) && !done($0) }
    }
    private func done(_ lv: Int) -> Bool { lv < Profile.pathLevels ? lv < app.profile.prog[world] : app.profile.rate[world][lv] > 0 }
    /// The level to play now. The page only moves up: finished levels are not played again.
    private var currentLevel: Int { min(app.profile.prog[world], Profile.pathLevels - 1) }
    static let windowBefore = 5, windowExtra = 5      // finished levels to scroll back to; locked levels reach this many past the top of the screen

    /// The ribbon. The current level rests 60% of the way down. Pulled back, the oldest level stops at 72%; pulled on, the fifth level
    /// ahead stops at 35%. Past that the page stretches like a rubber band, and ribbon and circles are drawn a whole window further both
    /// ways, so its ends are never seen.
    @ViewBuilder func path(_ g: MapGeo) -> some View {
        let pitch: CGFloat = Self.pitch * g.k
        let list = levels, cur = currentLevel, last = list.count - 1
        let window: CGFloat = g.y0 + (1214 + 26) * g.k          // it runs a little under the felt bar, as in the mockup
        let lo = max(0, cur - Self.windowBefore), hi = min(last, cur + Self.windowExtra)
        let home: CGFloat = -CGFloat(cur) * pitch - 0.6 * window
        let top: CGFloat = min(home, -CGFloat(hi) * pitch - 0.35 * window)
        let end: CGFloat = max(home, -CGFloat(lo) * pitch - 0.72 * window)
        let slack: CGFloat = end - top, total: CGFloat = slack + window
        let far = Int((0.75 * window / pitch).rounded(.up)) + 1
        let shown = Array(list[max(0, lo - far)...min(last, hi + far)])
        let rest: (Int) -> CGFloat = { lv in min(slack, max(0, -CGFloat(lv) * pitch - 0.6 * window - top)) }
        let content = ZStack(alignment: .topLeading) {
            ribbon(g, height: total + 2 * window).offset(y: -window)
            centreLine(g, height: total + 2 * window).offset(y: -window)
            ForEach(shown, id: \.self) { lv in node(lv, g).position(x: g.x0 + 333.5 * g.k, y: -CGFloat(lv) * pitch - top) }
            ForEach(shown, id: \.self) { lv in Color.clear.frame(width: 1, height: rest(lv) + window).id(lv).allowsHitTesting(false).accessibilityHidden(true) }     // where the page stops for each level
        }
        .frame(width: g.screen.width, height: total, alignment: .topLeading)
        if flat {
            content.offset(y: -rest(cur)).frame(width: g.screen.width, height: window, alignment: .topLeading).clipped()
        } else {
            ScrollViewReader { proxy in
                ScrollView(showsIndicators: false) { content }
                    .scrollBounceBehavior(.always, axes: .vertical)          // the rubber band at both ends of the path
                    .frame(width: g.screen.width, height: window)
                    .onAppear {
                        let won = app.justWon.flatMap { $0.world == world && !reduceMotion ? $0.level : nil }
                        proxy.scrollTo(won ?? cur, anchor: .bottom)
                        if goalsMoved() {
                            step = 0; waiting = { celebrate { proxy.scrollTo(cur, anchor: .bottom) } }; goalsOpen = true
                        } else { celebrate { proxy.scrollTo(cur, anchor: .bottom) } }
                    }
            }
            .frame(width: g.screen.width, height: window, alignment: .top).position(x: g.screen.width / 2, y: window / 2)
        }
    }

    /// Has a win moved one of today's goals since this page was last seen? (Not while the calendar or the awards are open over it.)
    @MainActor private func goalsMoved() -> Bool {
        let day = DayClock.dayNumber()
        guard !calendarOpen, !awardsOpen else { return false }
        if let g = app.profile.goals, g.day != day { app.update { $0.settleGoals(today: day) } }
        let now = app.profile.goals(on: day), seen = app.goalsSeen
        app.goalsSeen = now
        guard let seen, !seen.sameWork(as: now), now.levels > 0 || now.done.contains(true) else { return false }
        goalsBefore = seen.day == day ? seen : DayGoals(day: day)
        return true
    }

    @MainActor private func putAway() {
        goalsOpen = false; goalsBefore = nil
        let next = waiting; waiting = nil; next?()
    }

    /// Back from a win: the finished level gets its paw, then the next lock shakes, opens and falls away, and its circle turns coral.
    @MainActor private func celebrate(_ glide: @escaping @MainActor () -> Void) {
        guard let won = app.justWon else { return }
        if reduceMotion { app.justWon = nil; return }
        step = 0
        Task { @MainActor in
            @MainActor func at(_ wait: Double, _ s: Int, _ move: Animation, _ sound: Sfx?) async -> Bool {
                try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000)); guard app.justWon == won else { return false }
                withAnimation(move) { step = s }; if let sound { app.sfx(sound) }; return true
            }
            guard await at(0.5, 1, .easeIn(duration: 0.25), nil), await at(0.28, 2, .spring(response: 0.34, dampingFraction: 0.5), .put) else { return }
            try? await Task.sleep(nanoseconds: 450_000_000); withAnimation(.easeInOut(duration: 0.5)) { glide() }
            guard await at(0.4, 3, .linear(duration: 0.45), .tap), await at(0.5, 4, .spring(response: 0.34, dampingFraction: 0.55), .coin),
                  await at(0.48, 5, .easeIn(duration: 0.35), nil), await at(0.28, 6, .spring(response: 0.34, dampingFraction: 0.5), .good) else { return }
            try? await Task.sleep(nanoseconds: 450_000_000); if app.justWon == won { app.justWon = nil }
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

    private func number(_ lv: Int, _ g: MapGeo) -> some View {
        Text("\(lv + 1)").font(.system(size: 56 * g.k, weight: .heavy, design: .rounded)).foregroundStyle(Theme.cream)
            .shadow(color: Color(red: 0.35, green: 0.08, blue: 0.04).opacity(0.6), radius: 0, y: 2 * g.k)
    }

    /// One level button. Its state is clear from its shape as well as its colour: a paw print on a finished level, the number on the level
    /// to play now, the same padlock as the secret-message tile on levels still ahead, a gift for a bonus level.
    func node(_ lv: Int, _ g: MapGeo) -> some View {
        let finished = done(lv), bonus = lv >= Profile.pathLevels
        let here = !finished && lv == currentLevel
        let playable = here || (bonus && !finished)
        let d = 132 * g.k, disc = d * 318 / 366, up = -7.5 * g.k            // the felt disc is seen a little from above: its top face sits above the picture's middle
        let wonNow = app.justWon.map { $0.world == world && $0.level == lv } ?? false
        let opening = app.justWon != nil && here                     // the level that the win has just opened
        let red = opening ? step >= 4 : finished || playable
        return GiggleBurst(since: giggled[lv]) { Button { if playable { app.go(.play(world, lv)) } else if !reduceMotion { giggled[lv] = Date() } } label: {
            ZStack {
                Pic("m-circle", stretch: true).frame(width: d, height: disc)
                    .saturation(red ? 1 : 0.15).colorMultiply(Color(white: red ? 1 : 0.72))
                if finished {
                    Pic("m-paw", stretch: true).frame(width: d, height: disc).shadow(color: Color(red: 0.43, green: 0.06, blue: 0.02).opacity(0.7), radius: 1.5 * g.k, y: 1.5 * g.k)
                        .scaleEffect(wonNow && step < 2 ? 2.2 : 1, anchor: UnitPoint(x: 0.5, y: 0.43)).rotationEffect(.degrees(wonNow && step < 2 ? -26 : 0)).opacity(wonNow && step < 2 ? 0 : 1)
                    if wonNow { number(lv, g).offset(y: up).scaleEffect(step < 1 ? 1 : 0.01).opacity(step < 1 ? 1 : 0) }
                } else if opening {
                    ZStack {
                        Pic("m-lock-loop", stretch: true).rotationEffect(.degrees(step >= 4 ? 24 : 0), anchor: UnitPoint(x: 0.79, y: 0.44)).offset(y: step >= 4 ? -10 * g.k : 0)
                        Pic("m-lock-body", stretch: true)
                    }
                    .frame(width: 52 * g.k, height: 52 * g.k * 91 / 71).saturation(red ? 1 : 0.15).colorMultiply(Color(white: red ? 1 : 0.72)).shadow(color: .black.opacity(0.5), radius: 1, y: 1)
                    .modifier(Shake(t: step >= 3 ? 1.5 : 0)).rotationEffect(.degrees(step >= 5 ? 38 : 0)).offset(x: step >= 5 ? 18 * g.k : 0, y: step >= 5 ? 80 * g.k : 0).opacity(step >= 5 ? 0 : 1).offset(y: up)
                    number(lv, g).offset(y: up).scaleEffect(step >= 6 ? 1 : 0.01).opacity(step >= 6 ? 1 : 0)
                } else if playable {
                    Group {
                        if bonus { Image(systemName: "gift.fill").font(.system(size: 52 * g.k, weight: .heavy)) }
                        else { number(lv, g) }
                    }
                    .foregroundStyle(Theme.cream).shadow(color: Color(red: 0.35, green: 0.08, blue: 0.04).opacity(bonus ? 0.6 : 0), radius: 0, y: 2 * g.k).offset(y: up)
                } else {
                    Pic("m-lock", stretch: true).frame(width: 52 * g.k, height: 52 * g.k * 91 / 71).saturation(red ? 1 : 0.15).colorMultiply(Color(white: red ? 1 : 0.72)).shadow(color: .black.opacity(0.5), radius: 1, y: 1).offset(y: up)
                }
            }
            .frame(width: d * 1.2, height: d * 1.1)
        }
        .buttonStyle(SquashStyle(dims: false))
        .accessibilityLabel(finished ? "\(S.level(lv + 1)), \(S.starsOf(min(app.profile.rate[world][lv], 3)))" : playable ? S.level(lv + 1) : "\(S.level(lv + 1)), \(S.locked)") }
    }

    // MARK: the felt icon bar

    /// The felt bar, as Kelly arranged it: Store, Awards, Daily and the goals clipboard across the bar, pictures only (each has a spoken label).
    func bar(_ g: MapGeo) -> some View {
        let r = g.rect(0, 1214, 672, 1432)
        let items: [(String, String, String, CGFloat, () -> Void)] = [
            (S.store, "cart.fill", "m-i-cart", 88, { app.go(.store) }),
            (S.achievements, "rosette", "m-i-trophy", 88, { awardsOpen = true }),
            (S.daily, "calendar", "m-i-calendar", 88, { calendarOpen = true }),
        ]
        let xs: [CGFloat] = [88, 255, 418, 582]
        return ZStack(alignment: .topLeading) {
            Pic("m-bar", stretch: true).frame(width: r.width, height: r.height).position(x: r.midX, y: r.midY)
                .shadow(color: .black.opacity(0.4), radius: 6 * g.k, y: -3 * g.k).accessibilityHidden(true)
            ForEach(Array(items.enumerated()), id: \.offset) { i, it in
                Button(action: it.4) {
                    Pic(it.2) { Image(systemName: it.1).font(.system(size: 50 * g.k, weight: .bold)).foregroundStyle(Theme.cream) }
                        .frame(width: it.3 * g.k, height: it.3 * g.k).feltShadow(g.k * 0.9)
                        .frame(width: 100 * g.k, height: 100 * g.k).contentShape(Rectangle())
                        .overlay(alignment: .topTrailing) { if i == 1 { ClaimBadge(count: app.profile.claimable.count) } }
                }
                .buttonStyle(SquashStyle()).accessibilityLabel(it.0).position(x: g.x0 + xs[i] * g.k, y: g.y0 + 1316 * g.k)
            }
            Button { goalsOpen = true } label: { ObjectivesLabel(done: goalsBefore?.done ?? Objectives.done(app.profile), size: 96 * g.k).frame(width: 100 * g.k, height: 100 * g.k).contentShape(Rectangle())
                .overlay(alignment: .topTrailing) { if goalsBefore == nil { ClaimBadge(count: app.profile.goals(on: DayClock.dayNumber()).ready.count) } } }
                .buttonStyle(SquashStyle()).accessibilityLabel(S.objectives).position(x: g.x0 + xs[3] * g.k, y: g.y0 + 1316 * g.k)
        }
    }
}

/// The daily objectives: the clipboard with three boxes, and a felt check that pops into each box the moment that objective is done.
enum Objectives {
    static func done(_ p: Profile) -> [Bool] { p.goalsDone(on: DayClock.dayNumber()) }
}

struct ObjectivesLabel: View {
    let done: [Bool], size: CGFloat
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    var body: some View {
        ZStack {
            Pic("n-clipboard", stretch: true).frame(width: size * 0.78, height: size).feltShadow(size / 100)
            ForEach(0..<3, id: \.self) { i in
                // the three boxes down the clipboard (their middles, as fractions of its picture)
                Pic("n-check", stretch: true).frame(width: size * 0.175, height: size * 0.175 * 563 / 640)
                    .scaleEffect(done[i] ? 1 : 0.01).opacity(done[i] ? 1 : 0).rotationEffect(.degrees(done[i] ? 0 : -25))
                    .animation(reduceMotion ? nil : .interpolatingSpring(stiffness: 220, damping: 9).delay(Double(i) * 0.08), value: done[i])
                    .offset(x: size * 0.78 * (0.279 - 0.5), y: size * (0.4 + CGFloat(i) * 0.177 - 0.5))
            }
        }
        .frame(width: size, height: size)
    }
}

/// The envelope's giggle: a quick wobble and little hop, then a rest, over and over while a secret message is waiting.
struct GiggleView<Inner: View>: View {
    let active: Bool
    let inner: Inner
    init(active: Bool, @ViewBuilder inner: () -> Inner) { self.active = active; self.inner = inner() }

    /// Angle (degrees) and scale at a moment of a 2-second loop: 0.6 s of giggling, then rest.
    static func pose(at date: Date) -> (angle: Double, scale: Double) {
        let t: Double = date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 2.0)
        if t >= 0.6 { return (0, 1) }
        let fade: Double = 1.0 - t / 0.6
        let wobble: Double = sin(t * 10.0 * Double.pi) * 9.0 * fade
        let hop: Double = 1.0 + 0.1 * sin(t / 0.6 * Double.pi)
        return (wobble, hop)
    }

    var body: some View {
        if active {
            TimelineView(.animation) { timeline in wobble(timeline.date) }
        } else {
            inner
        }
    }

    func wobble(_ date: Date) -> some View {
        let p = Self.pose(at: date)
        return inner.rotationEffect(Angle.degrees(p.angle)).scaleEffect(p.scale)
    }
}

extension View {
    /// The felt look: a tight dark contact shadow plus a soft drop shadow, so flat pieces sit on the knit instead of printing on it.
    func feltShadow(_ k: CGFloat, strength: Double = 1) -> some View {
        self.shadow(color: .black.opacity(0.32 * strength), radius: 2 * k, x: 0, y: 2 * k)
            .shadow(color: .black.opacity(0.42 * strength), radius: 7 * k, x: 0, y: 6 * k)
    }
}


/// A level circle that can't be played giggles for a moment when tapped: a wobble and a little hop.
struct GiggleBurst<Inner: View>: View {
    let since: Date?
    let inner: Inner
    init(since: Date?, @ViewBuilder inner: () -> Inner) { self.since = since; self.inner = inner() }
    var body: some View {
        if let since {
            TimelineView(.animation) { timeline in pose(since, timeline.date) }
        } else {
            inner
        }
    }
    func pose(_ since: Date, _ now: Date) -> some View {
        let t: Double = now.timeIntervalSince(since)
        let live: Bool = t >= 0 && t < 0.6
        let fade: Double = live ? 1.0 - t / 0.6 : 0.0
        let angle: Double = live ? sin(t * 10.0 * Double.pi) * 12.0 * fade : 0.0
        let hop: Double = live ? 1.0 + 0.1 * sin(t / 0.6 * Double.pi) : 1.0
        return inner.rotationEffect(Angle.degrees(angle)).scaleEffect(hop)
    }
}
#endif
