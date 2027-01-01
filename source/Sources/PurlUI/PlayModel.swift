#if canImport(SwiftUI)
import SwiftUI
import Observation
import PurlCore

/// Ties one level's session to the app's profile, so every hint, check and payout is saved.
@Observable
final class PlayModel {
    var session: LevelSession
    var outOf: LevelSession.Help?       // set to show the out-of-hints / out-of-checks popup
    var outKind: Kind = .hint
    enum Kind { case hint, check }
    private let app: AppModel

    init?(app: AppModel, world: Int, level: Int) {
        guard let s = LevelSession(profile: app.profile, world: world, level: level) else { return nil }
        self.app = app; session = s
    }

    init?(app: AppModel, daily plan: DailyPlan) {
        guard let s = LevelSession(daily: plan, profile: app.profile) else { return nil }
        self.app = app; session = s
    }

    init?(app: AppModel, event plan: EventPlan, level: Int) {
        guard let s = LevelSession(event: plan, level: level, profile: app.profile) else { return nil }
        self.app = app; session = s
    }

    var puzzle: Puzzle { session.puzzle }
    var model: PuzzleModel { session.model }

    // MARK: idle tiles — when nobody has touched the game for a moment, one square after another giggles
    private(set) var giggling: Cell?
    private(set) var giggledAt: Date?
    @ObservationIgnored var touched = Date()

    /// Called once a second by the screen. Never the square being typed in, and never the same square twice running.
    @MainActor func idle(now: Date = Date()) {
        guard !puzzle.state.won, now.timeIntervalSince(touched) > 4, now.timeIntervalSince(giggledAt ?? .distantPast) > 1.8 else { return }
        if bead.map({ now.timeIntervalSince($0.at) > 5 }) ?? true, Bool.random() {                 // a bead runs along a dyed rope
            let ropes = model.links.indices.filter { !model.links[$0].side && model.links[$0].w < model.n && Choreography.isDyed(puzzle, model.links[$0]) && $0 != bead?.rope }
            if let q = ropes.randomElement() { bead = (q, now, Bool.random()); return }
        }
        var all: [Cell] = []
        for (w, row) in model.rows.enumerated() { for i in row.indices { let c = Cell(w, i); if c != puzzle.state.sel && c != giggling { all.append(c) } } }
        giggling = all.randomElement(); giggledAt = now
    }

    // MARK: movement — what is moving, in clock times, so the next letter never cuts a dance short
    struct Flight: Identifiable { let id = UUID(); let from: Cell, to: Cell; let at: Date; let letter: Character }
    private(set) var arrivedAt: Date?
    private(set) var lands: [Cell: Date] = [:]
    private(set) var words: [Int: Date] = [:]
    private(set) var pales: [Cell: Date] = [:]
    private(set) var dyes: [Int: (at: Date, back: Bool)] = [:]
    private(set) var flights: [Flight] = []
    private(set) var busy = false                    // true while anything moves: the screen redraws every frame only then
    private(set) var bead: (rope: Int, at: Date, up: Bool)?
    @ObservationIgnored var still = false            // Reduce Motion
    @MainActor static var pictures = false           // the tests' screenshots: no movement
    @ObservationIgnored private var until = Date.distantPast

    @MainActor private func keepMoving(for seconds: Double) {
        until = max(until, Date().addingTimeInterval(seconds)); guard !busy else { return }
        busy = true
        Task { @MainActor [weak self] in
            while let end = self?.until, end > Date() { try? await Task.sleep(nanoseconds: UInt64(max(0.02, end.timeIntervalSinceNow) * 1_000_000_000)) }
            self?.busy = false; self?.flights = []
        }
    }
    /// The level opens: the squares drop in one after another, then the ropes run out between them.
    @MainActor func arrive(still: Bool) { self.still = still || Self.pictures; guard !self.still, arrivedAt == nil else { return }; arrivedAt = Date(); keepMoving(for: 1.6) }

    /// Starts every movement that the last move asks for, and forgets the ones an undo took back.
    @MainActor private func act(from old: Puzzle) {
        let new = puzzle, now = Date(), m = model
        if !old.state.won, new.state.won, let a = session.award, a.first, session.level < Profile.pathLevels { app.justWon = .init(world: session.world, level: session.level) }
        lands = lands.filter { new.value($0.key.w, $0.key.i) != nil }; pales = pales.filter { new.lock($0.key.w, $0.key.i) }
        words = words.filter { new.ok($0.key) }; dyes = dyes.filter { Choreography.isDyed(new, m.links[$0.key]) }
        guard !still else { return }
        let c = Choreography.plan(from: old, to: new); guard c.length > 0 else { return }
        func clock(_ t: Double) -> Date { now.addingTimeInterval(t) }
        for (k, t) in c.lands { lands[k] = clock(t) }; for (k, t) in c.words { words[k] = clock(t) }; for (k, t) in c.pales { pales[k] = clock(t) }
        for (k, d) in c.dyes { dyes[k] = (clock(d.at), d.back) }
        flights += c.flights.map { Flight(from: $0.from, to: $0.to, at: clock($0.at), letter: m.letter($0.to)) }
        keepMoving(for: c.length + 0.1)
    }
    /// How far a square is from its place in its word's dance.
    func dancing(_ c: Cell, _ now: Date) -> TilePose {
        guard busy, let t = words[c.w] else { return .rest }
        return TilePose.dancing(model.world, now.timeIntervalSince(t) - Double(c.i) * Choreography.beat)
    }

    private var run = 0     // letters set in a row, so the notes climb the scale

    /// Plays what just happened: a note for a letter set, a thud for a wrong one, the win fanfare, the rosette chime.
    @MainActor private func hear(before: (set: Int, bad: Int, won: Bool)) {
        let s = puzzle.state, now = (set: s.val.count, bad: s.bad.count, won: s.won)
        if now.won && !before.won {
            app.sfx(.win)
            if session.award?.rosette == true { app.sfx(.rosette) }
        } else if now.bad > before.bad { run = 0; app.sfx(.no) }
        else if now.set != before.set { app.sfx(.put, index: run); run += 1 }
    }
    private var snap: (set: Int, bad: Int, won: Bool) { touched = Date(); let s = puzzle.state; return (s.val.count, s.bad.count, s.won) }

    @MainActor func type(_ ch: Character) { let b = snap, old = puzzle; app.update { session.type(ch, profile: &$0) }; act(from: old); hear(before: b) }
    @MainActor func tap(_ c: Cell) { let b = snap, old = puzzle; app.update { session.tap(c, profile: &$0) }; act(from: old); if snap == b { app.sfx(.tap) }; hear(before: b) }
    @MainActor func stick(_ pair: String) { let b = snap, old = puzzle; app.update { session.stick(pair, profile: &$0) }; act(from: old); hear(before: b) }
    /// Arrow keys: step the selection to a neighbouring square.
    @MainActor func move(_ dw: Int, _ di: Int) {
        let rows = model.rows, s = puzzle.state.sel
        var w = s.w + dw, i = s.i + di
        w = max(0, min(rows.count - 1, w)); i = max(0, min(rows[w].count - 1, i))
        tap(Cell(w, i))
    }
    @MainActor func erase() { touched = Date(); let old = puzzle; session.back(); act(from: old); app.sfx(.undo); run = 0 }
    /// The red x on a wrong letter: rubs that letter out.
    @MainActor func rub(_ c: Cell) { touched = Date(); let old = puzzle; session.rub(c); act(from: old); app.sfx(.undo); run = 0 }
    @MainActor func undo() { touched = Date(); let old = puzzle; session.undo(); act(from: old); app.sfx(.undo); run = 0 }
    @MainActor func hint() {
        var r = LevelSession.Help.notAvailable
        let b = snap, old = puzzle
        app.update { r = session.hint(profile: &$0) }
        act(from: old)
        if r != .needsMore { app.sfx(.hint); if snap.won && !b.won { hear(before: (b.set, b.bad, false)) } }
        if r == .needsMore { outKind = .hint; outOf = r }
    }
    @MainActor func check() {
        var r = LevelSession.Help.notAvailable
        app.update { r = session.check(profile: &$0) }
        if r != .needsMore { app.sfx(snap.bad > 0 ? .no : .good) }
        if r == .needsMore { outKind = .check; outOf = r }
    }
}
#endif
