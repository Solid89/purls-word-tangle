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
        var all: [Cell] = []
        for (w, row) in model.rows.enumerated() { for i in row.indices { let c = Cell(w, i); if c != puzzle.state.sel && c != giggling { all.append(c) } } }
        giggling = all.randomElement(); giggledAt = now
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

    @MainActor func type(_ ch: Character) { let b = snap; app.update { session.type(ch, profile: &$0) }; hear(before: b) }
    @MainActor func tap(_ c: Cell) { let b = snap; app.update { session.tap(c, profile: &$0) }; if snap == b { app.sfx(.tap) }; hear(before: b) }
    @MainActor func stick(_ pair: String) { let b = snap; app.update { session.stick(pair, profile: &$0) }; hear(before: b) }
    /// Arrow keys: step the selection to a neighbouring square.
    @MainActor func move(_ dw: Int, _ di: Int) {
        let rows = model.rows, s = puzzle.state.sel
        var w = s.w + dw, i = s.i + di
        w = max(0, min(rows.count - 1, w)); i = max(0, min(rows[w].count - 1, i))
        tap(Cell(w, i))
    }
    @MainActor func erase() { touched = Date(); session.back(); app.sfx(.undo); run = 0 }
    @MainActor func undo() { touched = Date(); session.undo(); app.sfx(.undo); run = 0 }
    @MainActor func hint() {
        var r = LevelSession.Help.notAvailable
        let b = snap
        app.update { r = session.hint(profile: &$0) }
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
