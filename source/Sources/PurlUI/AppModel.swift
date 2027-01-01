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
    @ObservationIgnored private var cloudWatch: NSObjectProtocol?
    #if canImport(AVFoundation)
    @ObservationIgnored public let audio = SoundPlayer()
    #endif
    #if canImport(GameKit)
    @ObservationIgnored private let gameCenter = GameCenterManager()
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
        if let cloud = store?.cloud as? ICloudMirror {
            cloudWatch = cloud.observe { [weak self] in self?.mergeFromCloud() }
        }
    }

    /// Another device uploaded a copy: merge it in (never losing progress) and save the result.
    public func mergeFromCloud() {
        guard let data = store?.cloud?.fetch(), let remote = try? JSONDecoder().decode(Profile.self, from: data) else { return }
        let merged = ProfileMerge.merge(profile, remote.sanitized()).sanitized()
        guard merged != profile else { return }
        profile = merged
        persist()
    }

    /// Change the profile and save it.
    public func update(_ change: (inout Profile) -> Void) {
        change(&profile)
        persist()
    }

    private func persist() {
        profile.stamp = Date().timeIntervalSince1970; store?.save(profile)
        #if canImport(GameKit)
        if store != nil { gameCenter.submit(profile) }     // only new or higher values are sent
        #endif
    }

    /// Sign in to Game Center (quietly) once the game is on screen.
    @MainActor public func startGameCenter() {
        #if canImport(GameKit)
        gameCenter.start()
        #endif
    }

    /// The level just won for the first time: the level page then plays its paw and the next lock opening, once.
    public struct Won: Equatable, Sendable { public let world: Int, level: Int }
    public var justWon: Won?
    /// The clipboard as the level page last showed it: when a win has moved a goal since, it comes up by itself first.
    var goalsSeen: DayGoals?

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
    /// Today's puzzle itself, a Worlds puzzle or a secret message: what Play and the clipboard's Daily Puzzle button open.
    var dailyRoute: Route { MessageDailyPlan(day: DayClock.dayNumber(), profile: profile) == nil ? .dailyPlay : .dailySecret }
    public func back() { if !path.isEmpty { path.removeLast() } }
    public func home() { path.removeAll() }

    /// The model to start the app with. Launch with the argument `-purlShowcase` (Xcode scheme or `xcrun simctl launch`) to
    /// get a ready-made mid-game demo save for screenshots; it lives in memory only and never touches the real save.
    public static func forLaunch() -> AppModel {
        if ProcessInfo.processInfo.arguments.contains("-purlShowcase") {
            let m = AppModel(store: nil)
            m.update { $0 = Profile.showcase() }
            return m
        }
        return AppModel(store: defaultStore())
    }

    /// The standard save folder for the app.
    public static func defaultStore() -> ProfileStore? {
        guard let base = try? FileManager.default.url(for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true) else { return nil }
        return ProfileStore(folder: base.appendingPathComponent("Purl", isDirectory: true), cloud: ICloudMirror())
    }
}
#endif
