#if canImport(SwiftUI)
import SwiftUI
import Observation
import PurlCore

/// Where the player can go. Every route has a way back; no screen is a dead end.
public enum Route: Hashable {
    case worlds, messages, map, home, daily, settings
    case world(Int)              // a world's level path
    case play(Int, Int)          // world, level
    case dailyPlay               // today's Worlds daily puzzle
    case dailySecret             // today's Secret Messages daily
    case secret(Int)             // a secret message
    case store                   // the real-money store
    case achievements
    case event                   // the running seasonal event
    case eventPlay(Int)          // one of its five levels
}

/// The app's state: the saved profile and the navigation path. Saves after every change.
@Observable
public final class AppModel {
    public var profile: Profile
    public var path: [Route] = []
    private let store: ProfileStore?
    #if canImport(AVFoundation)
    @ObservationIgnored public let audio = SoundPlayer()
    #endif
    #if canImport(StoreKit)
    /// StoreKit 2 wiring; made on first use.
    @ObservationIgnored public lazy var shop = StoreManager(app: self)
    #endif

    public init(store: ProfileStore?) {
        self.store = store
        var p = store?.load() ?? Profile()
        p.newDay(date: DayClock.dateString())
        profile = p
        persist()
    }

    /// Change the profile and save it.
    public func update(_ change: (inout Profile) -> Void) {
        change(&profile)
        persist()
    }

    private func persist() { store?.save(profile) }

    /// A sound effect, if the sound toggle is on.
    @MainActor public func sfx(_ s: Sfx, index: Int = 0, volume: Float = 1) {
        #if canImport(AVFoundation)
        audio.play(s, index: index, volume: volume, on: profile.settings.sound)
        #endif
    }

    /// Make the music match the toggle (called at start and whenever it changes).
    @MainActor public func syncMusic() {
        #if canImport(AVFoundation)
        audio.music(on: profile.settings.music)
        #endif
    }

    public func go(_ r: Route) { path.append(r) }
    public func back() { if !path.isEmpty { path.removeLast() } }
    public func home() { path.removeAll() }

    /// The standard save folder for the app.
    public static func defaultStore() -> ProfileStore? {
        guard let base = try? FileManager.default.url(for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true) else { return nil }
        return ProfileStore(folder: base.appendingPathComponent("Purl", isDirectory: true))
    }
}
#endif
