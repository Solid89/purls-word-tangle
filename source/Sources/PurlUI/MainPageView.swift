#if canImport(SwiftUI)
import SwiftUI

/// The main page: the intro picture with one big red Play button low, and nothing else (no bottom buttons, no tiles).
struct MainPageView: View {
    let play: () -> Void
    var body: some View {
        IntroStage { lay in PlayPatchButton(lay: lay, action: play) }
    }
}
#endif
