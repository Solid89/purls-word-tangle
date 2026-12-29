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
    static var store: String { t("store.title", "Store") }
    static var storeButtons: String { t("store.buttons", "Buttons") }
    static var storeHelp: String { t("store.help", "Hints and checks") }
    static var storeBundles: String { t("store.bundles", "Bundles") }
    static var storeCosmetics: String { t("store.cosmetics", "Cozy extras") }
    static var storeFree: String { t("store.free", "Every world, level, message and daily puzzle is free. Everything here is optional.") }
    static var storeUnavailable: String { t("store.unavailable", "The store isn't available right now. Your game is not affected.") }
    static var storeTerms: String { t("store.terms", "One-time purchases through the App Store. No subscriptions, no ads. Buttons, hints and checks arrive when you buy them; Restore brings back bundles and cozy extras.") }
    static var storeThanks: String { t("store.thanks", "Thank you!") }
    static var storeOwned: String { t("store.owned", "Owned") }
    static var storeBuy: String { t("store.buy", "Buy") }
    static var storeUnlocked: String { t("store.unlocked", "unlocked") }
    static var storePending: String { t("store.pending", "Waiting for approval. It will arrive when it's approved.") }
    static var storeFailed: String { t("store.failed", "That didn't go through. Nothing was charged.") }
    static var storeUnverified: String { t("store.unverified", "Apple couldn't confirm that purchase. Nothing was added.") }
    static var storeRestored: String { t("store.restored", "Your cozy extras are back.") }
    static var storeRestoredNothing: String { t("store.restoredNothing", "Nothing new to restore.") }
    static var restore: String { t("store.restore", "Restore Purchases") }
    static var getMore: String { t("store.getMore", "Get more") }
    static var buttonsWord: String { t("word.buttons", "buttons") }
    static var hintsWord: String { t("word.hints", "hints") }
    static var checksWord: String { t("word.checks", "checks") }
    static var achievements: String { t("ach.title", "Awards") }
    static var achMain: String { t("ach.main", "Achievements") }
    static var achLong: String { t("ach.long", "Long-term goals") }
    static var achClaim: String { t("ach.claim", "Claim") }
    static var achClaimed: String { t("ach.claimed", "Claimed") }
    static var achReady: String { t("ach.ready", "Ready to claim") }
    static var achReward: String { t("ach.reward", "Reward:") }
    static var achAlready: String { t("ach.already", "you already had it, so here are buttons instead") }
    static var hintOne: String { t("word.hint", "hint") }
    static var checkOne: String { t("word.check", "check") }
}
