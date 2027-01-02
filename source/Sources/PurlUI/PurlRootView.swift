#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The one view the app hosts:  `PurlRootView(model: AppModel(store: AppModel.defaultStore()))`.
public struct PurlRootView: View {
    @State private var model: AppModel
    @State private var intro: Intro = .loading
    @State private var saying = LoadingSayings.saying(launch: Intro.nextLaunch())
    public init(model: AppModel) { _model = State(initialValue: model) }

    public var body: some View {
        @Bindable var app = model
        NavigationStack(path: $app.path) {
            LevelMapView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .daily: LevelMapView(calendarOpen: true)
                    case .dailyPlay: PuzzleScreen(daily: model)
                    case .dailySecret: SecretScreen(daily: model)
                    case .secret(let i): SecretScreen(app: model, index: i)
                    case .play(let w, let l): PuzzleScreen(app: model, world: w, level: l)
                    case .store:
                        #if canImport(StoreKit)
                        StoreView()
                        #endif
                    case .achievements: LevelMapView(awardsOpen: true)
                    case .event: EventView()
                    case .eventPlay(let i): PuzzleScreen(event: model, level: i)
                    case .settings: SettingsView()
                    case .home: HomeView()
                    }
                }
        }
        .overlay {
            switch intro {
            case .loading:
                LoadingView(saying: saying) { withAnimation(.easeInOut(duration: 0.5)) { intro = .main } }.transition(.opacity)
            case .main:
                MainPageView { withAnimation(.easeInOut(duration: 0.5)) { intro = .done } }.transition(.opacity)
            case .done: EmptyView()
            }
        }
        .environment(model)
        .tint(Theme.stitch)
        .task { model.startGameCenter() }
        #if canImport(UserNotifications)
        .task { if model.profile.settings.reminders { Reminders.refresh(enabled: true, profile: model.profile) }; model.syncMusic() }
        .onChange(of: model.profile.lastDaily) { _, _ in if model.profile.settings.reminders { Reminders.refresh(enabled: true, profile: model.profile) } }
        #endif
    }
}

/// Where the intro is: the loading screen (every launch), then the main page with Play, then the game.
enum Intro {
    case loading, main, done
    /// How many launches have happened before this one, counted on the device, so each launch shows the next saying.
    static func nextLaunch() -> Int {
        let key = "purl-launch-count", d = UserDefaults.standard
        let n = d.integer(forKey: key); d.set(n + 1, forKey: key); return n
    }
}
#endif
