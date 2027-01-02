import Foundation
import PurlCore

/// English-only, externalised strings. Every visible word goes through here so nothing is baked into art
/// and a Localizable file can replace the defaults later.
enum S {
    static func t(_ key: String, _ fallback: String) -> String {
        NSLocalizedString(key, tableName: "Localizable", bundle: .module, value: fallback, comment: "")
    }
    static var loading: String { t("loading", "Loading...") }
    static var title: String { t("title", "Purl's Word Tangle") }
    static var worlds: String { t("hub.worlds", "Worlds") }
    static var messages: String { t("hub.messages", "Secret Messages") }
    static var map: String { t("hub.map", "Map") }
    static var home: String { t("hub.home", "Home") }
    static var daily: String { t("hub.daily", "Daily") }
    static var settings: String { t("hub.settings", "Settings") }
    static var back: String { t("nav.back", "Back") }
    static var comingSoon: String { t("soon", "Coming soon!") }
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
    static var outBody: String { t("play.outBody", "Earn more from the daily calendar and the daily clipboard, or get some in the store.") }
    static var ok: String { t("ok", "OK") }
    static var levelDone: String { t("play.done", "Level complete") }
    static var next: String { t("play.next", "Continue") }
    static var toPath: String { t("play.toPath", "Back to levels") }
    static func levels(_ a: Int, _ b: Int) -> String { t("levels", "Levels") + " \(a)\u{2013}\(b)" }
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
    static func streak(_ n: Int) -> String { t("streak.pre", "Streak:") + " \(n) " + (n == 1 ? t("streak.day", "day") : t("streak.days", "days")) }
    static func dailyEarned(_ b: Int, _ s: Int) -> String { "+\(b) " + t("buttons.lower", "buttons") + "  ·  " + streak(s) }
    static var dailyAway: String { t("daily.away", "Borrowed words from a world you haven't opened yet") }
    static var dailySecretHint: String { t("daily.secretHint", "An extra message, with a brand-new key") }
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
    static var awTrophies: String { t("aw.trophies", "Trophies") }
    static var awMedals: String { t("aw.medals", "Medals") }
    static var awRosettes: String { t("aw.rosettes", "Rosettes") }
    static var awEarned: String { t("aw.earned", "Earned") }
    static func awGot(_ what: String) -> String { String(format: t("aw.got", "You got %@!"), what) }
    static var achClaim: String { t("ach.claim", "Claim") }
    static var achClaimed: String { t("ach.claimed", "Claimed") }
    static var achReady: String { t("ach.ready", "Ready to claim") }
    static var hintOne: String { t("word.hint", "hint") }
    static var checkOne: String { t("word.check", "check") }
    static var sound: String { t("set.sound", "Sound effects") }
    static var music: String { t("set.music", "Music") }
    static var reminders: String { t("set.reminders", "Daily reminder") }
    static var restoreNote: String { t("set.restoreNote", "Brings back bundles and cozy extras you bought before. Buttons, hints and checks are delivered once, when you buy them.") }
    static var howTitle: String { t("how.title", "How to play") }
    static var howBody: String { t("how.body", "Fill each row with a word that fits the clue. Where two rows have the same letter side by side, a thread joins them, and one letter fills both. Solve the bonus word first for a rosette. In Secret Messages, every symbol is one letter, the same all the way through.") }
    static var privacyTitle: String { t("privacy.title", "Privacy") }
    static var privacyBody: String { t("privacy.body", "Purl works fully offline. There is no account, no ads and no tracking. Your progress stays on your device, with optional iCloud sync between your own devices. Reminders are local notifications only.") }
    static var purchaseTitle: String { t("purchase.title", "Purchases") }
    static var purchaseBody: String { t("purchase.body", "Every world, level, message and daily puzzle is free. Purchases are optional, one-time and handled by Apple. There are no subscriptions. Refunds are handled by Apple.") }
    static var gameTitle: String { t("game.title", "Purl's Word Tangle") }
    static var play: String { t("play", "Play") }
    static var aboutLine: String { t("about.line", "Purl's Word Tangle") }
    static var pause: String { t("pause", "Pause") }
    static var resume: String { t("resume", "Resume") }
    static var leave: String { t("leave", "Leave puzzle") }
    static var remindTitle: String { t("remind.title", "Purl's waiting") }
    static var remindBody: String { t("remind.body", "Today's puzzle is ready.") }
    /// The friendly wording of one reminder: the streak nudge, or one of six gentle "today's puzzle" lines.
    static func remindBody(_ item: ReminderItem) -> String {
        if case .streakAtRisk(let n) = item.kind { return String(format: t("remind.streak", "Your %d-day streak is still safe. Play today's puzzle before bedtime!"), n) }
        let lines = [t("remind.v0", "Today's puzzle is ready."), t("remind.v1", "Purl found a new tangle for you."),
                     t("remind.v2", "A little yarn, a little word. Got a minute?"), t("remind.v3", "Purl saved you a cosy spot by the rug."),
                     t("remind.v4", "Today's puzzle is sitting here, all snug."), t("remind.v5", "Pop in for one quick puzzle?")]
        return lines[item.variant % lines.count]
    }
    static var rubOut: String { t("play.rubOut", "Delete this wrong letter") }
    static var goalsTitle: String { t("goals.title", "Today's goals") }
    static var goalDaily: String { t("goals.daily", "Solve the daily puzzle to earn 1 hint") }
    static var goalLevels: String { t("goals.levels", "Finish 3 levels to earn 1 check") }
    static var goalDailyShort: String { t("goals.daily.short", "Solve the daily puzzle") }
    static var goalLevelsShort: String { t("goals.levels.short", "Finish 3 levels") }
    static var goalEarlyShort: String { t("goals.early.short", "Solve a bonus word early") }
    static var goalEarly: String { t("goals.early", "Solve a bonus word early to earn 1 hint") }
    static var goalsGo: String { t("goals.go", "Daily Puzzle") }
    static var goalsClose: String { t("goals.close", "Keep playing") }
    static var goalDone: String { t("goals.done", "Done") }
    static var objectives: String { t("objectives.title", "Goals") }
    static var eventTitle: String { t("event.title", "Seasonal event") }
    static var eventNone: String { t("event.none", "No event right now. Winter Week, Spring Stitch, Summer Fair and Autumn Harvest each come once a year.") }
    static var eventComplete: String { t("event.complete", "Event complete!") }
    static var eventDays: String { t("event.window", "Runs") }
    static func eventLevels(_ n: Int) -> String { "\(n) / 5 " + t("event.levels", "levels") }
    static var rosetteWon: String { t("win.rosette", "Rosette!") }
    static var foundIt: String { t("win.found", "You found:") }
    static var worldDone: String { t("win.world", "World finished!") }
    static var ladderTitle: String { t("ladder.title", "Daily bonus") }
    static var ladderClaim: String { t("ladder.claim", "Claim") }
    static func ladderDay(_ n: Int) -> String { t("ladder.day", "Day") + " \(n)" }
    static var ladderMystery: String { t("ladder.mystery", "Surprise collectible") }
    static func ladderOf(_ n: Int) -> String { String(format: t("ladder.of", "Day %d of 7"), n) }
    static var carryOn: String { t("cal.carryOn", "Carry on") }
    static var daysInRow: String { t("cal.daysInRow", "days in a row") }
    static var dayInRow: String { t("cal.dayInRow", "day in a row") }
    static var yarnSaves: String { t("cal.yarnSaves", "Saves a missed day") }
    static func yarnBack(_ n: Int) -> String { String(format: t("cal.yarnBack", "Back on day %d"), n) }
    static var placeIt: String { t("cal.placeIt", "Give it a place at home") }
    static var todayWord: String { t("cal.today", "today") }
    /// Monday to Sunday: the letters on the calendar's squares, and the whole names for VoiceOver.
    static var weekLetters: [String] { let s = t("cal.letters", "M T W T F S S").split(separator: " ").map(String.init); return s.count == 7 ? s : ["M", "T", "W", "T", "F", "S", "S"] }
    static var weekDays: [String] { let s = t("cal.days", "Monday Tuesday Wednesday Thursday Friday Saturday Sunday").split(separator: " ").map(String.init); return s.count == 7 ? s : weekLetters }
    static var skip: String { t("skip", "Skip") }
    static var gotIt: String { t("gotIt", "Got it") }
    static var tutNext: String { t("tut.next", "Next") }
    static var tutStart: String { t("tut.start", "Start") }
    static var introTitle: String { t("intro.title", "Secret Messages") }
    /// A world's tutorial page: title, three lines, button.
    static func worldTip(_ w: Int) -> [String] {
        let all: [[String]] = [
            ["How to play", "Every row is a word. The title is your clue.", "Yarn joins every pair of matching letters.", "Squares with a star spell the bonus word at the bottom. Solve it first to win a rosette and extra buttons.", "Start"],
            ["Mind the knotholes", "Some branches disappear into a knothole.", "The letters that go in at the top come out at the bottom, in any order.", "Fill in a letter and its branch grows out to show you where it goes.", "Start growing"],
            ["Stuck together", "Some squares are stuck together in twos.", "Fill both at once with a pair of candies.", "Every other square needs typing.", "Dig in"],
            ["Words that sprout", "Some words are still seeds.", "Solve a word and the next one sprouts.", "Letters you already found will be waiting for you.", "Start planting"],
            ["Frozen solid", "Some letters are frozen inside the ice.", "Get the squares beside one right and it melts.", "You can’t type into the ice.", "Start melting"],
            ["Meet the cogs", "Tap a cog to turn it to its next letter.", "Cogs on the same chain turn together.", "Plain squares still need typing.", "Start turning"],
            ["Floating letters", "No typing up here. Tap a floating rock to use its letter.", "There is one rock for each letter, and you need them all.", "You still type the bonus word.", "Lift off"],
        ]
        let i = min(max(w, 0), all.count - 1)
        return all[i].enumerated().map { t("tip.\(i).\($0.offset)", $0.element) }
    }
    static var keyFind: String { t("key.find", "Find the icon") }
    static var keyTap: String { t("key.tap", "Tap its key") }
    static var keyFills: String { t("key.fills", "Every match fills") }
    static var introSealed: String { t("intro.sealed", "A secret message has arrived") }
    static var introOpen: String { t("intro.open", "Open the envelope") }
    static var introHoop: String { t("intro.hoop", "Stitch the message back together") }
    static func message(_ n: Int) -> String { String(format: t("msg.number", "Message %d"), n) }
    /// What is different about a world's secret messages: a title and three lines.
    static func messageTip(_ w: Int) -> [String] {
        let all: [[String]] = [
            ["Worn symbols", "Some symbols have worn away.", "Work out those letters from the rest of the word.", "Finish the word and its symbols come back."],
            ["Wrapped squares", "Some squares are still wrapped.", "Fill in a square beside one.", "The ribbon comes off, and you see its symbol."],
            ["Covered lines", "Only the first two lines show.", "Solve a whole line.", "The next line is uncovered."],
            ["Back to front", "These lines are seen in the ice, back to front.", "Read each one from right to left.", "Every symbol still stands for one letter."],
            ["Turning in twos", "Letters come in pairs here.", "The cog under a square shows its partner.", "Place one letter and its partner goes in too."],
            ["Lost spaces", "The spaces between the words are gone.", "Solve a word and a gap opens beside it.", "Every symbol still stands for one letter."],
        ]
        let i = min(max(w, 1), all.count) - 1
        return all[i].enumerated().map { t("msgtip.\(i + 1).\($0.offset)", $0.element) }
    }
    static var introKey: String { t("intro.key", "Every icon stands for a letter") }
    static var homeTitle: String { t("home.title", "Purl's Home") }
    static var room: String { t("home.room", "Room") }
    static var shown: String { t("home.shown", "shown") }
    static var space: String { t("home.space", "Space") }
    static var worldMap: String { t("map.title", "World Map") }
    static var moonCorner: String { t("home.moon", "Moonlight corner") }
    static var empty: String { t("home.empty", "empty") }
    static var purlAtHome: String { t("home.purl", "Purl on her rug") }
    static var trayTitle: String { t("home.tray", "Your collection") }
    static var trayEmpty: String { t("home.tray.empty", "Finish levels to find collectibles for your shelves.") }
    static var pickSpace: String { t("home.pick", "Now tap a space on the shelf.") }
    static var hoopsEmpty: String { t("home.hoops.empty", "Solve a Secret Message and it hangs here.") }
    static var shopTitle: String { t("home.shop", "Purl's shop") }
    static var buy: String { t("buy", "Buy") }
    static var notEnough: String { t("notenough", "not enough buttons") }
    static var hangWall: String { t("hang.wall", "Your wall of hung messages") }
    static var hangCaptions: [String] { [t("hang.0", "Your message is ready"), t("hang.1", "Purl lifts it up"), t("hang.2", "Hang it on the wall"), t("hang.3", "Well stitched!")] }
    static var ufoTitle: String { t("ufo.title", "The UFO has landed!") }
    static var ufoBody: String { t("ufo.body", "The last piece of your collection. Every collectible is yours.") }
}
