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

    func type(_ ch: Character) { app.update { session.type(ch, profile: &$0) } }
    func tap(_ c: Cell) { app.update { session.tap(c, profile: &$0) } }
    func stick(_ pair: String) { app.update { session.stick(pair, profile: &$0) } }
    func erase() { session.back() }
    func undo() { session.undo() }
    func hint() {
        var r = LevelSession.Help.notAvailable
        app.update { r = session.hint(profile: &$0) }
        if r == .needsMore { outKind = .hint; outOf = r }
    }
    func check() {
        var r = LevelSession.Help.notAvailable
        app.update { r = session.check(profile: &$0) }
        if r == .needsMore { outKind = .check; outOf = r }
    }
}
#endif
