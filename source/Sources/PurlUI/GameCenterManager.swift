#if canImport(SwiftUI) && canImport(GameKit)
import Foundation
import GameKit
import PurlCore
#if canImport(UIKit)
import UIKit
#endif

/// Game Center: signs the player in quietly (nothing is shown if they are signed out or say no) and reports the
/// achievement progress and three leaderboard scores described by `GameCenterPlan`. Only new or higher values are sent,
/// and a failed send is simply tried again next time. The game never waits on Game Center.
final class GameCenterManager: @unchecked Sendable {
    private var reported: GameCenterPlan.Report?
    private var signedIn = false
    private let defaultsKey = "purl.gc.reported"

    init() {
        if let d = UserDefaults.standard.data(forKey: defaultsKey) { reported = try? JSONDecoder().decode(Stored.self, from: d).report }
    }

    func start() {
        GKLocalPlayer.local.authenticateHandler = { [weak self] vc, _ in
            Task { @MainActor in
                #if canImport(UIKit)
                if let vc, let top = Self.topController() { top.present(vc, animated: true) }
                #endif
                self?.signedIn = GKLocalPlayer.local.isAuthenticated
            }
        }
    }

    /// Report what changed in this save since the last successful report.
    func submit(_ profile: Profile) {
        guard signedIn || GKLocalPlayer.local.isAuthenticated else { return }
        let delta = GameCenterPlan.report(for: profile).changes(since: reported)
        guard !delta.isEmpty else { return }
        let achievements = delta.achievements.map { id, pct -> GKAchievement in
            let a = GKAchievement(identifier: id); a.percentComplete = pct; a.showsCompletionBanner = pct >= 100; return a
        }
        Task {
            do {
                if !achievements.isEmpty { try await GKAchievement.report(achievements) }
                for (board, score) in delta.scores { try await GKLeaderboard.submitScore(score, context: 0, player: GKLocalPlayer.local, leaderboardIDs: [board.id]) }
                var merged = reported ?? GameCenterPlan.Report()
                for (k, v) in delta.achievements { merged.achievements[k] = v }
                for (k, v) in delta.scores { merged.scores[k] = v }
                reported = merged
                if let d = try? JSONEncoder().encode(Stored(report: merged)) { UserDefaults.standard.set(d, forKey: defaultsKey) }
            } catch { /* offline or not signed in: the same values are sent next time */ }
        }
    }

    private struct Stored: Codable {
        var achievements: [String: Double], scores: [String: Int]
        init(report: GameCenterPlan.Report) {
            achievements = report.achievements; scores = Dictionary(uniqueKeysWithValues: report.scores.map { ($0.key.rawValue, $0.value) })
        }
        var report: GameCenterPlan.Report {
            var r = GameCenterPlan.Report(); r.achievements = achievements
            for (k, v) in scores { if let b = GameCenterPlan.Board(rawValue: k) { r.scores[b] = v } }
            return r
        }
    }

    #if canImport(UIKit)
    @MainActor private static func topController() -> UIViewController? {
        let scene = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }.first
        var top = scene?.windows.first(where: \.isKeyWindow)?.rootViewController
        while let next = top?.presentedViewController { top = next }
        return top
    }
    #endif
}
#endif
