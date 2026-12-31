#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// The one view the app hosts:  `PurlRootView(model: AppModel(store: AppModel.defaultStore()))`.
public struct PurlRootView: View {
    @State private var model: AppModel
    @State private var onTitle = true
    public init(model: AppModel) { _model = State(initialValue: model) }

    public var body: some View {
        @Bindable var app = model
        NavigationStack(path: $app.path) {
            HubView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .worlds: WorldsView()
                    case .messages: MessagesView()
                    case .daily: DailyView()
                    case .dailyPlay: PuzzleScreen(daily: model)
                    case .dailySecret: SecretScreen(daily: model)
                    case .secret(let i): SecretScreen(app: model, index: i)
                    case .world(let w): LevelPathView(world: w)
                    case .play(let w, let l): PuzzleScreen(app: model, world: w, level: l)
                    case .store:
                        #if canImport(StoreKit)
                        StoreView()
                        #else
                        PlaceholderScreen(title: S.store)
                        #endif
                    case .achievements: AchievementsView()
                    case .event: EventView()
                    case .eventPlay(let i): PuzzleScreen(event: model, level: i)
                    case .settings: SettingsView()
                    case .map: MapView()
                    case .home: HomeView()
                    }
                }
        }
        .overlay { if onTitle { TitleView { withAnimation(.easeOut(duration: 0.25)) { onTitle = false } }.transition(.opacity) } }
        .environment(model)
        .tint(Theme.stitch)
        .task { model.startGameCenter() }
        #if canImport(UserNotifications)
        .task { if model.profile.settings.reminders { Reminders.refresh(enabled: true, profile: model.profile) }; model.syncMusic() }
        .onChange(of: model.profile.lastDaily) { _, _ in if model.profile.settings.reminders { Reminders.refresh(enabled: true, profile: model.profile) } }
        #endif
    }
}

/// A screen not built yet. It always has a visible way back, so no exit leaves a dead end.
struct PlaceholderScreen: View {
    @Environment(AppModel.self) private var app
    let title: String
    var body: some View {
        ZStack {
            Theme.teal.ignoresSafeArea()
            StitchedCard {
                VStack(spacing: 14) {
                    Text(title).font(.system(.title, design: .rounded, weight: .heavy)).foregroundStyle(Theme.ink)
                    Text(S.comingSoon).font(.system(.body, design: .rounded)).foregroundStyle(Theme.ink)
                    Button(S.back) { app.back() }.buttonStyle(.borderedProminent)
                }
            }
            .padding(30)
        }
        .purlScreen(title)
    }
}
#endif
