#if canImport(SwiftUI) && canImport(AVFoundation)
import AVFoundation
import PurlCore

/// Plays the game's sounds and the lofi music. Both follow the Settings toggles. Mixes with other audio and
/// follows the silent switch (ambient), so the game never takes over the phone.
@MainActor
public final class SoundPlayer {
    private var cache: [String: Data] = [:]
    private var live: [AVAudioPlayer] = []
    private var music: AVAudioPlayer?
    private var tune = 0
    private var prepared = false

    nonisolated public init() {}
    private var interruption: NSObjectProtocol?
    private var wantMusic = false

    private func prepare() {
        guard !prepared else { return }
        prepared = true
        #if os(iOS)
        try? AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
        // A phone call, Siri or an alarm pauses the music; pick it up again when that ends (if the toggle is still on).
        interruption = NotificationCenter.default.addObserver(forName: AVAudioSession.interruptionNotification, object: nil, queue: .main) { [weak self] note in
            guard let raw = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt, AVAudioSession.InterruptionType(rawValue: raw) == .ended else { return }
            Task { @MainActor in
                guard let self, self.wantMusic else { return }
                try? AVAudioSession.sharedInstance().setActive(true)
                if let m = self.music, !m.isPlaying { m.play() }
            }
        }
        #endif
    }

    public func play(_ sfx: Sfx, index: Int = 0, volume: Float = 1, on: Bool) {
        guard on else { return }
        prepare()
        let key = "\(sfx.rawValue)\(sfx == .put ? min(index, 9) : 0)"
        let data = cache[key] ?? Synth.wav(Synth.render(sfx, index: index))
        cache[key] = data
        live.removeAll { !$0.isPlaying }
        guard live.count < 8, let p = try? AVAudioPlayer(data: data) else { return }
        p.volume = volume; p.prepareToPlay(); p.play(); live.append(p)
    }

    /// Start, stop or switch the music to match the toggle. Fades so it never jumps.
    public func music(on: Bool) {
        wantMusic = on
        if !on { if let m = music, m.isPlaying { m.setVolume(0, fadeDuration: 0.4); let old = m; Task { try? await Task.sleep(nanoseconds: 450_000_000); old.stop() }; music = nil }; return }
        guard music == nil else { return }
        prepare()
        #if os(iOS)
        if AVAudioSession.sharedInstance().isOtherAudioPlaying { return }     // the player is listening to their own music or a podcast: stay quiet
        #endif
        let name = tune == 0 ? "lofi" : "lofi2"
        guard let url = Bundle.module.url(forResource: name, withExtension: "mp3"), let p = try? AVAudioPlayer(contentsOf: url) else { return }
        p.numberOfLoops = -1; p.volume = 0; p.prepareToPlay(); p.play(); p.setVolume(0.3, fadeDuration: 1.5)
        music = p
    }

    /// The other of the two tunes.
    public func nextTune(on: Bool) {
        tune = 1 - tune
        if let m = music { m.stop(); music = nil }
        music(on: on)
    }
}
#endif
