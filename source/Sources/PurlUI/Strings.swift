import Foundation

/// English-only, externalised strings. Every visible word goes through here so nothing is baked into art
/// and a Localizable file can replace the defaults later.
enum S {
    static func t(_ key: String, _ fallback: String) -> String {
        NSLocalizedString(key, tableName: "Localizable", bundle: .module, value: fallback, comment: "")
    }
    static var title: String { t("title", "Purl's Word Tangle") }
    static var worlds: String { t("hub.worlds", "Worlds") }
    static var messages: String { t("hub.messages", "Secret Messages") }
    static var map: String { t("hub.map", "Map") }
    static var home: String { t("hub.home", "Home") }
    static var daily: String { t("hub.daily", "Daily") }
    static var settings: String { t("hub.settings", "Settings") }
    static var back: String { t("nav.back", "Back") }
    static var comingSoon: String { t("soon", "Coming soon") }
    static var buttons: String { t("buttons", "Buttons") }
    static var worldsBlurb: String { t("hub.worlds.blurb", "Join the yarn, find the word") }
    static var messagesBlurb: String { t("hub.messages.blurb", "Crack the icon key") }
    static var hint: String { t("play.hint", "Hint") }
    static var check: String { t("play.check", "Check") }
    static var undo: String { t("play.undo", "Undo") }
    static var erase: String { t("play.erase", "Erase") }
    static var bonusWord: String { t("play.bonus", "Bonus word") }
    static var outOfHints: String { t("play.outHints", "Out of hints") }
    static var outOfChecks: String { t("play.outChecks", "Out of checks") }
    static var outBody: String { t("play.outBody", "Hints and checks top up to three every day, and you earn them as you play.") }
    static var ok: String { t("ok", "OK") }
    static var levelDone: String { t("play.done", "Level complete") }
    static var next: String { t("play.next", "Next level") }
    static var toPath: String { t("play.toPath", "Back to levels") }
    static var locked: String { t("locked", "Locked") }
    static func level(_ n: Int) -> String { t("level", "Level") + " \(n)" }
    static func earned(_ n: Int) -> String { "+\(n) " + t("buttons.lower", "buttons") }
    static func starsOf(_ n: Int) -> String { "\(n) " + t("stars", "stars") }
    static func finishToOpen(_ n: Int, _ world: String) -> String { t("open.pre", "Finish") + " \(n) " + t("open.mid", "levels in") + " " + world + " " + t("open.post", "to open") }
    static func needStars(_ n: Int) -> String { t("needStars", "Needs") + " \(n) " + t("stars", "stars") }
    static var pairs: String { t("play.pairs", "Pick a pair of candies") }
    static var secretTitle: String { t("msg.title", "Secret Messages") }
    static var quiltClosed: String { t("msg.closed", "Finish 5 levels in Woolly Hollow and a corner of the quilt comes loose.") }
    static var msgWorldWait: String { t("msg.wait", "Read every message in the world before this one.") }
    static var msgTap: String { t("msg.tap", "Tap a symbol, then a letter. Every square with that symbol changes.") }
    static var msgDone: String { t("msg.done", "Message read") }
    static var dailyTitle: String { t("daily.title", "Daily puzzle") }
    static var dailyDone: String { t("daily.done", "Done for today. Come back tomorrow!") }
    static var dailyPlay: String { t("daily.play", "Play today's puzzle") }
    static func streak(_ n: Int) -> String { t("streak.pre", "Streak:") + " \(n) " + t("streak.days", "days") }
    static func dailyEarned(_ b: Int, _ s: Int) -> String { "+\(b) " + t("buttons.lower", "buttons") + "  ·  " + streak(s) }
    static var dailyAway: String { t("daily.away", "Borrowed words from a world you haven't opened yet") }
    static var dailySecretHint: String { t("daily.secretHint", "A message you've read, with a brand-new key") }
}
