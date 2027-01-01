#if canImport(SwiftUI)
import SwiftUI

/// The main page: the intro picture with one big red Play button low, and nothing else (no bottom buttons, no tiles).
struct MainPageView: View {
    let play: () -> Void
    var body: some View {
        IntroStage { u in
            VStack(spacing: 0) {
                Spacer(minLength: 0)
                PlayPatchButton(u: u, action: play).padding(.top, u * 0.12)
                Spacer(minLength: 0)
            }
        }
    }
}
#endif
