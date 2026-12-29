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
}
