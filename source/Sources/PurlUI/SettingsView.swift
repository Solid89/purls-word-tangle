#if canImport(SwiftUI)
import SwiftUI
import PurlCore

/// Settings: sound, music, reminders, Restore Purchases, how to play, and the plain-English policies.
struct SettingsView: View {
    @Environment(AppModel.self) private var app

    private func toggle(_ title: String, _ symbol: String, _ keyPath: WritableKeyPath<Profile.Settings, Bool>, art: String? = nil, then: ((Bool) -> Void)? = nil) -> some View {
        let on = app.profile.settings[keyPath: keyPath]
        return Toggle(isOn: Binding(get: { app.profile.settings[keyPath: keyPath] },
                             set: { v in app.update { $0.settings[keyPath: keyPath] = v }; then?(v) })) {
            Label {
                Text(title)
            } icon: {
                if let art { Pic(art + (on ? "-on" : "-off")) { Image(systemName: symbol) }.frame(width: 34, height: 34) }   // round felt icon; the slash shows "off"
                else { Image(systemName: symbol) }
            }
            .font(.system(.headline, design: .rounded, weight: .bold))
        }
        .tint(Theme.stitch)
    }

    var body: some View {
        ZStack {
            Theme.teal.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 14) {
                    StitchedCard {
                        VStack(alignment: .leading, spacing: 12) {
                            toggle(S.sound, "speaker.wave.2.fill", \.sound, art: "nav-sound")
                            toggle(S.music, "music.note", \.music, art: "nav-music") { _ in app.syncMusic() }
                            #if canImport(UserNotifications)
                            toggle(S.reminders, "bell.fill", \.reminders) { Reminders.refresh(enabled: $0, profile: app.profile) }
                            #else
                            toggle(S.reminders, "bell.fill", \.reminders)
                            #endif
                        }
                        .foregroundStyle(Theme.ink)
                    }
                    #if canImport(StoreKit)
                    RestoreCard()
                    #endif
                    info(S.howTitle, S.howBody)
                    PoliciesCard()
                    Text(S.aboutLine).font(.system(.footnote, design: .rounded)).foregroundStyle(Theme.cream.opacity(0.85))
                }
                .padding(16)
            }
        }
        .purlScreen(S.settings, gear: false)
    }

    func info(_ title: String, _ body: String) -> some View {
        StitchedCard {
            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.system(.headline, design: .rounded, weight: .heavy))
                Text(body).font(.system(.subheadline, design: .rounded))
            }
            .frame(maxWidth: .infinity, alignment: .leading).foregroundStyle(Theme.ink)
        }
        .accessibilityElement(children: .combine)
    }
}

#if canImport(StoreKit)
struct RestoreCard: View {
    @Environment(AppModel.self) private var app
    var body: some View {
        let shop = app.shop
        StitchedCard {
            VStack(alignment: .leading, spacing: 8) {
                Button { Task { await shop.restore() } } label: { Label(S.restore, systemImage: "arrow.clockwise").frame(maxWidth: .infinity, minHeight: 44) }
                    .buttonStyle(.borderedProminent).tint(Theme.stitch).disabled(shop.busy)
                Text(S.restoreNote).font(.system(.footnote, design: .rounded))
            }
            .foregroundStyle(Theme.ink)
        }
        .alert(shop.notice ?? "", isPresented: Binding(get: { shop.notice != nil }, set: { if !$0 { shop.notice = nil } })) { Button(S.ok) { shop.notice = nil } }
    }
}
#endif

/// The pause menu used on every puzzle screen.
struct PauseMenu: View {
    @Environment(AppModel.self) private var app
    var body: some View {
        Menu {
            Button(S.resume, systemImage: "play.fill") {}
            Button(S.settings, systemImage: "gearshape.fill") { app.go(.settings) }
            Button(S.leave, systemImage: "rectangle.portrait.and.arrow.right", role: .destructive) { app.back() }
        } label: { Image(systemName: "pause.circle.fill").font(.title2).frame(width: 44, height: 44) }
        .accessibilityLabel(S.pause)
    }
}
#endif
