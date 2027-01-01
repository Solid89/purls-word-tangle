import Foundation

public extension Profile {
    /// A friendly mid-game save for App Store screenshots and demos: a few worlds opened, stars and rosettes earned, a
    /// streak going, buttons in the pocket, decorations on the shelves, messages on the wall, Moonlight owned.
    /// It only ever lives in memory (see `AppModel.forLaunch`), so it never touches a real save.
    static func showcase() -> Profile {
        var p = Profile()
        p.prog = [50, 50, 50, 12, 0, 0, 0]
        for w in 0..<Profile.worlds {
            let done = p.prog[w]
            p.rate[w] = (0..<Profile.levelsPerWorld).map { $0 < done ? (($0 + w) % 4 == 0 ? 2 : 3) : 0 }
            p.rosette[w] = (0..<Profile.levelsPerWorld).map { $0 < done && $0 % 3 == 0 }
        }
        p.buttons = 1240; p.hints = 5; p.checks = 5
        p.owned = [0, 3, 5, 8, 12, 17, 22, 30, 42]
        p.streak = 12; p.best = 12; p.lastDaily = 0
        p.messages = (0..<Profile.messageCount).map { $0 % 10 < ($0 / 10 < 3 ? 6 : 2) ? 1 : 0 }
        p.ladderDay = 3; p.ladderClaimed = false
        _ = p.place(0, in: 1); _ = p.place(3, in: 2); _ = p.place(5, in: 5); _ = p.place(17, in: 7)
        _ = p.place(42, in: moonlightSpaces[0])
        p.settings.music = false; p.settings.reminders = false
        return p.sanitized()
    }
}
