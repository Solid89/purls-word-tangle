#if canImport(SwiftUI) && canImport(AppKit)
import XCTest
import SwiftUI
@testable import PurlUI
import PurlCore

/// Renders screens to PNG on the Mac runner so the look can be checked without a phone.
/// Set PURL_SHOTS to a folder to keep the pictures (CI uploads that folder).
@MainActor
final class RenderTests: XCTestCase {
    func render(_ name: String, _ view: some View, size: CGSize) throws {
        let r = ImageRenderer(content: view.frame(width: size.width, height: size.height))
        r.scale = 2
        let image = try XCTUnwrap(r.nsImage, "\(name) did not render")
        let tiff = try XCTUnwrap(image.tiffRepresentation)
        let png = try XCTUnwrap(NSBitmapImageRep(data: tiff)?.representation(using: .png, properties: [:]))
        XCTAssertGreaterThan(png.count, 2000, "\(name) looks empty")
        if let dir = ProcessInfo.processInfo.environment["PURL_SHOTS"] {
            try FileManager.default.createDirectory(atPath: dir, withIntermediateDirectories: true)
            try png.write(to: URL(fileURLWithPath: dir).appendingPathComponent("\(name).png"))
        }
    }

    func testHubRenders() throws {
        let app = AppModel(store: nil)
        try render("hub-iphone", PurlRootView(model: app), size: CGSize(width: 393, height: 852))
        try render("hub-ipad", PurlRootView(model: app), size: CGSize(width: 820, height: 1180))
    }

    func testWorldsPathAndPuzzleRender() throws {
        PlayModel.pictures = true                                     // the pictures show the board at rest
        let app = AppModel(store: nil)
        app.update { $0.prog = [12, 3, 0, 0, 0, 0, 0] }
        try render("worlds", NavigationStack { WorldsView() }.environment(app), size: CGSize(width: 393, height: 852))
        try render("path", NavigationStack { LevelPathView(world: 0) }.environment(app), size: CGSize(width: 393, height: 852))
        for (name, w, lv) in [("puzzle-wool", 0, 3), ("puzzle-clay", 3, 2), ("puzzle-ice", 4, 4), ("puzzle-brass", 5, 4), ("puzzle-moon", 6, 0), ("puzzle-candy", 2, 3), ("puzzle-wood", 1, 20)] {
            let a = AppModel(store: nil)
            a.update { $0.prog = [50, 50, 50, 50, 50, 50, 20]; $0.markSeen(Seen.worldsTutorial); for w in 1...6 { $0.markSeen(Seen.world(w)) } }
            try render(name, NavigationStack { PuzzleScreen(app: a, world: w, level: lv) }.environment(a), size: CGSize(width: 393, height: 852))
        }
        let l = AppModel(store: nil)
        l.update { $0.prog = [50, 50, 50, 50, 50, 50, 20]; $0.markSeen(Seen.worldsTutorial); for w in 1...6 { $0.markSeen(Seen.world(w)) } }
        try render("tutorial", NavigationStack { PuzzleScreen(app: l, world: 0, level: 0) }.environment(l).overlay { WorldsTutorial(world: 0, settled: true) {}.environment(l) }, size: CGSize(width: 393, height: 852))
        try render("fetti", HStack(spacing: 0) { Burst(at: 0.3); Burst(at: 0.7); Burst(at: 1.1) }.background(Theme.teal).environment(l), size: CGSize(width: 1179, height: 852))
        if let wrong = PlayModel(app: l, world: 0, level: 1) {          // two wrong letters after a check: each wears its red x
            wrong.still = true; wrong.tap(Cell(1, 1)); wrong.type("Z"); wrong.check(); wrong.tap(Cell(1, 1))
            try render("play-wrong", PuzzleBody(play: wrong, world: 0, level: 1).environment(l).background(Theme.deepTeal), size: CGSize(width: 393, height: 852))
        }
        try render("goals", LevelMapView(flat: true).environment(l).overlay { GoalsCard(settled: true, daily: {}, close: {}).environment(l) }, size: CGSize(width: 393, height: 852))
        let t = DayClock.dayNumber(); l.update { $0.goals = DayGoals(day: t, daily: true, levels: 2, early: true, paid: [0]) }      // one claimed, one to claim, one on its way
        try render("goals-claim", LevelMapView(flat: true).environment(l).overlay { GoalsCard(settled: true, daily: {}, close: {}).environment(l) }, size: CGSize(width: 393, height: 852))
        try render("tutorial-ice", WorldsTutorial(world: 4, settled: true) {}.environment(l), size: CGSize(width: 393, height: 852))
        try render("tutorial-ipad", WorldsTutorial(world: 0, settled: true) {}.environment(l), size: CGSize(width: 1194, height: 834))
        try render("puzzle-first", NavigationStack { PuzzleScreen(app: l, world: 0, level: 0) }.environment(l), size: CGSize(width: 393, height: 852))
        // halfway through: VEST has an E (plain ropes), then COFFEE is finished (its ropes are dyed, its squares coral)
        if let play = PlayModel(app: l, world: 0, level: 1) {
            play.still = true; play.tap(Cell(1, 1)); play.type("E")
            try render("play-plain", PuzzleBody(play: play, world: 0, level: 1).environment(l).background(Theme.deepTeal), size: CGSize(width: 393, height: 852))
            play.tap(Cell(0, 1)); play.type("O")
            try render("play-dyed", PuzzleBody(play: play, world: 0, level: 1).environment(l).background(Theme.deepTeal), size: CGSize(width: 393, height: 852))
        }
        // the daily, finished: the felt card with Purl waving
        let d = AppModel(store: nil); d.update { $0.markSeen(Seen.worldsTutorial) }
        let today = PlayModel(app: d, daily: DailyPlan(day: 20822, profile: d.profile))     // a Monday: Woolly Hollow, where every square is typed
        if let today {
            today.still = true
            for _ in 0..<8 {                                          // frozen squares open as their neighbours are filled, so go round again
                for w in 0...today.model.n { for i in 0..<today.model.rows[w].count where !today.session.isWon && today.puzzle.value(w, i) == nil {
                    today.tap(Cell(w, i)); if today.puzzle.state.sel == Cell(w, i) { today.type(today.model.letter(Cell(w, i))) }
                } }
            }
            XCTAssertNotNil(today.session.dailyAward)
            for (name, size) in [("win-daily", CGSize(width: 393, height: 852)), ("win-daily-ipad", CGSize(width: 834, height: 1194))] {
                try render(name, PuzzleBody(play: today, world: 0, level: -1).environment(d).background(Theme.deepTeal).overlay { WinCard(play: today, world: 0, level: -1, settled: true).environment(d) }, size: size)
            }
        }
        try render("puzzle-ipad", NavigationStack { PuzzleScreen(app: l, world: 0, level: 0) }.environment(l), size: CGSize(width: 820, height: 1180))
        try render("puzzle-landscape", NavigationStack { PuzzleScreen(app: l, world: 0, level: 3) }.environment(l), size: CGSize(width: 852, height: 393))
        try render("puzzle-landscape-ipad", NavigationStack { PuzzleScreen(app: l, world: 0, level: 3) }.environment(l), size: CGSize(width: 1180, height: 820))
    }

    /// The loading screen and main page at the three sizes that matter: iPhone upright, iPad upright, iPad on its side.
    func testIntroRenders() throws {
        let a = AppModel(store: nil)
        let sizes: [(String, CGSize)] = [("iphone", CGSize(width: 393, height: 852)), ("ipad", CGSize(width: 820, height: 1180)), ("ipad-land", CGSize(width: 1180, height: 820))]
        for (n, sz) in sizes {
            try render("loading-\(n)", LoadingView(progress: 0.55) { }.environment(a), size: sz)
            try render("main-\(n)", MainPageView { }.environment(a), size: sz)
        }
    }

    /// The main level page (the page Play opens) at iPhone, iPad upright and iPad on its side, with a mid-game save.
    func testLevelPageRenders() throws {
        let a = AppModel(store: nil)
        a.update { p in p.prog[0] = 7; p.rate[0] = (0..<50).map { $0 < 7 ? 3 : 0 }; p.buttons = 120 }
        let sizes: [(String, CGSize)] = [("iphone", CGSize(width: 393, height: 852)), ("ipad", CGSize(width: 820, height: 1180)), ("ipad-land", CGSize(width: 1180, height: 820))]
        for (n, sz) in sizes { try render("levels-\(n)", LevelMapView(flat: true).environment(a), size: sz) }
        // the other five worlds, and the end of the path
        for w in 1...5 {
            let b = AppModel(store: nil); b.update { p in for i in 0..<w { p.prog[i] = 50 }; p.prog[w] = w == 1 ? 0 : 23 }
            try render("levels-w\(w)", LevelMapView(flat: true).environment(b), size: CGSize(width: 393, height: 852))
        }
        for w in 0..<6 { for lv in stride(from: 0, to: 50, by: 10) { for n in Felt.things(w, level: lv) { XCTAssertTrue(PicCache.has(n), n) } } }
        let e = AppModel(store: nil); e.update { $0.prog = [50, 50, 50, 50, 50, 50, 0] }
        try render("levels-end", LevelMapView(flat: true).environment(e), size: CGSize(width: 393, height: 852))
        // back from a win, halfway: the paw is in, the next lock is open and its circle has turned coral
        let u = AppModel(store: nil); u.update { $0.prog[0] = 3 }; u.justWon = .init(world: 0, level: 2)
        try render("levels-won", LevelMapView(flat: true, step: 0).environment(u), size: CGSize(width: 393, height: 852))
        try render("levels-unlock", LevelMapView(flat: true, step: 4).environment(u), size: CGSize(width: 393, height: 852))
    }

    /// The Daily screen (done and not done) and Settings, to look at the new art.
    func testTitleDailyAndSettingsRender() throws {
        let a = AppModel(store: nil)
        a.update { p in let t = DayClock.dayNumber(); p.streak = 4; p.best = 6; p.lastDaily = t; p.solvedDays = [t - 3, t - 1, t]; p.savedDays = [t - 2]; p.spare = 0; p.ladderDay = 3; p.ladderClaimed = true; p.buttons = 300 }
        let size = CGSize(width: 393, height: 852)
        try render("outof", ZStack { Color.gray; OutOfCard(hint: true, more: {}, close: {}) }.environment(a), size: size)
        try render("poses", HStack { PurlPose(.wave); PurlPose(.peek) }.padding().background(Color.gray).environment(a), size: CGSize(width: 393, height: 180))
        try render("daily", LevelMapView(flat: true).environment(a).overlay { CalendarCards(settled: true) {}.environment(a) }, size: size)
        try render("settings", NavigationStack { SettingsView() }.environment(a), size: size)
    }

    /// The Map, Home and level path with a mid-game save, so the art on them can be looked at (scroll views draw blank in a render,
    /// so these draw the content inside them).
    func testMapHomeAndLevelPathRender() throws {
        let a = AppModel(store: nil)
        a.update { p in
            p.prog = [20, 14, 6, 0, 0, 0, 0]; p.buttons = 640
            p.rate[0] = (0..<Profile.pathLevels).map { $0 < 12 ? 3 : 0 }; p.rate[1] = (0..<Profile.pathLevels).map { $0 < 8 ? 2 : 0 }
            p.owned = [0, 3, 5, 12, 17, 22, 42]; p.messages[0] = 5; p.messages[1] = 2
            p.place(0, in: 1); p.place(3, in: 2); p.place(42, in: Profile.moonlightSpaces[0])
        }
        let size = CGSize(width: 393, height: 852)
        try render("map", NavigationStack { MapView() }.environment(a), size: size)
        try render("map-ipad", NavigationStack { MapView() }.environment(a), size: CGSize(width: 820, height: 1180))
        try render("home", ZStack { Color(red: 0.55, green: 0.36, blue: 0.22); HomeView(flat: true) }.environment(a), size: CGSize(width: 393, height: 1900))
        try render("path-full", ZStack { Theme.teal; LevelPathView(world: 0, flat: true) }.environment(a), size: size)
    }

    func testMessagesDailyAndSecretRender() throws {
        let a = AppModel(store: nil)
        a.update { $0.prog = [12, 8, 0, 0, 0, 0, 0]; $0.messages[0] = 4; $0.messages[1] = 2 }
        let size = CGSize(width: 393, height: 852)
        try render("messages", NavigationStack { MessagesView() }.environment(a), size: size)
        #if canImport(StoreKit)
        try render("store", NavigationStack { StoreView() }.environment(a), size: size)
        #endif
        a.update { $0.rate[0][0] = 3; $0.prog[0] = 12; $0.rosette[0][0] = true }
        a.update { $0.stats.on = ["r1": 20525, "r2": 20546, "first-stitch": 20525]; $0.stats.claimed = ["first-stitch"]; $0.stats.eventRosettes = 4 }
        for (name, shelf) in [("awards-rosettes", AwardsFolder.Shelf.rosettes), ("awards-trophies", .trophies), ("awards-medals", .medals)] {
            try render(name, LevelMapView(flat: true).environment(a).overlay { AwardsFolder(settled: true, shelf: shelf) {}.environment(a) }, size: CGSize(width: 393, height: 852))
        }
        try render("awards-ipad", LevelMapView(flat: true).environment(a).overlay { AwardsFolder(settled: true) {}.environment(a) }, size: CGSize(width: 820, height: 1180))
        try render("settings", NavigationStack { SettingsView() }.environment(a), size: size)
        try render("event", NavigationStack { EventView() }.environment(a), size: size)
        try render("guide-worlds", WorldsTutorial(world: 0, settled: true) { }.environment(a), size: size)
        try render("guide-envelope", SecretIntro(settled: true) { }.environment(a), size: size)
        try render("guide-policies", ScrollView { PoliciesCard().padding() }.background(Theme.teal).environment(a), size: size)
        try render("daily", LevelMapView(flat: true).environment(a).overlay { CalendarCards(settled: true) {}.environment(a) }, size: size)
        let fresh = AppModel(store: nil)
        try render("daily-new", LevelMapView(flat: true).environment(fresh).overlay { CalendarCards(settled: true) {}.environment(fresh) }, size: size)
        try render("daily-ipad", LevelMapView(flat: true).environment(fresh).overlay { CalendarCards(settled: true) {}.environment(fresh) }, size: CGSize(width: 820, height: 1180))
        for (name, i, sz) in [("secret-0", 0, size), ("secret-worn", 13, size), ("secret-wrapped", 21, size), ("secret-lines", 33, size), ("secret-ice", 43, size), ("secret-cogs", 53, size), ("secret-ipad", 0, CGSize(width: 1180, height: 820)), ("secret-ipad-tall", 0, CGSize(width: 820, height: 1180)), ("secret-side", 0, CGSize(width: 852, height: 393)), ("secret-small", 3, CGSize(width: 375, height: 667))] {
            let b = AppModel(store: nil)
            b.update { $0.prog = [50, 50, 50, 50, 50, 50, 50]; $0.buttons = 175; for k in 0..<i { $0.messages[k] = 3 }; $0.markSeen(Seen.envelopeIntro); for w in 1...6 { $0.markSeen(Seen.message(w)) } }
            try render(name, SecretScreen(app: b, index: i).environment(b), size: sz)
        }
        try render("guide-twist", SecretIntro(settled: true, twist: 5) { }.environment(a), size: size)
        let c = AppModel(store: nil); c.update { $0.prog[0] = 5; $0.markSeen(Seen.envelopeIntro) }
        if let m = SecretModel(app: c, index: 0) {
            m.type(m.puzzle.state.sel == "Q" ? "X" : "Q"); m.check()
            try render("secret-wrong", SecretBody(model: m).environment(c).background(Theme.deepTeal), size: size)
            while !m.puzzle.state.won, let s = m.puzzle.open().first(where: { m.puzzle.value($0) != m.puzzle.m.real($0) }) { m.select(s); m.type(m.puzzle.m.real(s)) }
            XCTAssertTrue(m.puzzle.state.won)
            try render("secret-won", SecretBody(model: m).background(Theme.deepTeal).overlay { SecretWin(model: m, settled: true) { } }.environment(c), size: size)
        } else { XCTFail("the first message should open at level 5") }
    }

    func testEverySymbolHasItsPicture() {
        for s in Set(Content.shared.messages.flatMap { $0.symbols.values }).union(["cog"]) { XCTAssertTrue(PicCache.has("p-sy-" + s) && PicCache.has("p-sk-" + s), s) }
        for s in ["p-t-brown", "p-t-soil", "tile-wrapped"] { XCTAssertTrue(PicCache.has(s), s) }
    }

    func testModelSavesAndNavigates() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("purl-ui-\(UUID().uuidString)")
        let store = ProfileStore(folder: dir)
        let app = AppModel(store: store)
        app.update { $0.buttons = 77 }
        XCTAssertEqual(store.load().buttons, 77)
        app.go(.worlds); app.go(.map)
        XCTAssertEqual(app.path, [.worlds, .map])
        app.back(); XCTAssertEqual(app.path, [.worlds])
        app.home(); XCTAssertTrue(app.path.isEmpty)
    }
}
#endif
