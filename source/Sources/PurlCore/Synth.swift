import Foundation

/// The game's sound effects, made from simple tones (thumb piano, soft round tone, glassy bell, felt knocks), the same
/// recipes as the web build, so there are no recorded files and nothing to license. Rendered here so it can be tested
/// anywhere; the app only has to play the samples.
public enum Sfx: String, CaseIterable, Sendable {
    case tap, put, no, hint, undo, good, word, bonus, win, coin, rosette, chime
}

public enum Synth {
    public static let sampleRate = 22050

    /// Mono samples in -1...1 for one effect. `index` picks the scale step for `put` (the nth letter set in a row climbs).
    public static func render(_ sfx: Sfx, index: Int = 0) -> [Float] {
        var m = Mix()
        let scale = [72, 74, 76, 79, 81, 84, 86, 88, 91, 93]
        switch sfx {
        case .tap: m.knock(0, 0.2, 420, 240, 0.07)
        case .put: m.knock(0, 0.16, 300, 160, 0.06); m.note(scale[max(0, min(9, index))], 0, 0.26, 0.55)
        case .no: m.note(55, 0, 0.24, 0.28, 1); m.note(52, 0.13, 0.22, 0.36, 1)
        case .hint: for (k, n) in [79, 84, 88, 91].enumerated() { m.note(n, Double(k) * 0.06, 0.13, 0.8, 2) }
        case .undo: m.note(76, 0, 0.16, 0.25); m.note(72, 0.07, 0.16, 0.3)
        case .good: m.note(76, 0, 0.2, 0.5); m.note(84, 0.11, 0.2, 0.8)
        case .word: for (k, n) in [72, 76, 79, 84, 88].enumerated() { m.note(n, Double(k) * 0.075, 0.2, 0.9) }
        case .bonus: for (k, n) in [76, 79, 84, 88, 91, 96].enumerated() { m.note(n, Double(k) * 0.08, 0.17, 1.2, 2) }
        case .win:
            for n in [60, 67, 72, 76] { m.note(n, 0, 0.15, 1.8, 1) }
            for (k, n) in [79, 84, 88, 86, 91].enumerated() { m.note(n, 0.1 + Double(k) * 0.13, 0.2, 1.2) }
        case .coin: m.note(88, 0, 0.18, 0.3, 2); m.note(93, 0.08, 0.2, 0.8, 2)
        case .rosette:
            for (k, n) in [72, 76, 79, 84].enumerated() { m.note(n, Double(k) * 0.09, 0.2, 0.7) }
            for n in [84, 88, 91] { m.note(n, 0.42, 0.13, 1.6, 2) }
        case .chime: for (k, n) in [91, 88, 93, 96].enumerated() { m.note(n, Double(k) * 0.09, 0.12, 1.1, 2) }
        }
        return m.finish()
    }

    /// A 16-bit mono WAV file of the samples, for any player that wants a file or data.
    public static func wav(_ samples: [Float]) -> Data {
        var d = Data()
        func u32(_ v: UInt32) { withUnsafeBytes(of: v.littleEndian) { d.append(contentsOf: $0) } }
        func u16(_ v: UInt16) { withUnsafeBytes(of: v.littleEndian) { d.append(contentsOf: $0) } }
        let bytes = UInt32(samples.count * 2)
        d.append(contentsOf: Array("RIFF".utf8)); u32(36 + bytes); d.append(contentsOf: Array("WAVEfmt ".utf8))
        u32(16); u16(1); u16(1); u32(UInt32(sampleRate)); u32(UInt32(sampleRate * 2)); u16(2); u16(16)
        d.append(contentsOf: Array("data".utf8)); u32(bytes)
        for s in samples { u16(UInt16(bitPattern: Int16(max(-1, min(1, s)) * 32767))) }
        return d
    }

    private struct Mix {
        var out = [Float](repeating: 0, count: Synth.sampleRate * 4)
        var end = 0
        let sr = Double(Synth.sampleRate)

        mutating func add(_ at: Double, _ dur: Double, _ f: (Double) -> Double) {
            let a = Int(at * sr), n = Int(dur * sr)
            guard a + n < out.count else { return }
            for i in 0..<n { out[a + i] += Float(f(Double(i) / sr)) }
            end = max(end, a + n)
        }

        /// kind 0 thumb piano, 1 soft round tone, 2 glassy bell
        mutating func note(_ midi: Int, _ at: Double, _ v: Double, _ long: Double, _ kind: Int = 0) {
            let f = 440 * pow(2, Double(midi - 69) / 12)
            let parts: [[(Double, Double, Double)]] = [[(1, 1, 1), (2, 0.22, 0.4), (5.4, 0.1, 0.12)], [(1, 1, 1), (2, 0.08, 0.5)], [(1, 0.8, 1), (3, 0.22, 0.6), (4.2, 0.1, 0.35)]]
            for (h, a, l) in parts[kind] {
                let top = v * a, attack = kind == 1 ? 0.02 : 0.005, stop = 0.03 + long * l
                add(at, stop + 0.03) { t in
                    let env = t < attack ? 0.0001 * pow(top / 0.0001, t / attack) : (t < stop ? top * pow(0.0001 / top, (t - attack) / (stop - attack)) : 0)
                    return env * sin(2 * .pi * f * h * t)
                }
            }
        }

        /// A felt or wooden bump: a quickly falling tone.
        mutating func knock(_ at: Double, _ v: Double, _ from: Double, _ to: Double, _ long: Double) {
            add(at, long + 0.02) { t in
                let u = min(1, t / long), phase = 2 * .pi * (from * long / log(to / from)) * (pow(to / from, u) - 1)
                let env = t < 0.004 ? 0.0001 * pow(v / 0.0001, t / 0.004) : (t < long ? v * pow(0.0001 / v, (t - 0.004) / (long - 0.004)) : 0)
                return env * sin(phase)
            }
        }

        /// Master level, a soft echo, and a gentle limit so nothing ever clips.
        mutating func finish() -> [Float] {
            let d = Int(0.21 * sr), tail = d * 4, n = min(out.count, end + tail)
            var x = Array(out[0..<n]), echo = [Float](repeating: 0, count: n)
            for i in d..<n { echo[i] = (x[i - d] * 0.2 + echo[i - d] * 0.28) }
            for i in 0..<n { x[i] = tanh((x[i] + echo[i]) * 0.55) }
            while let last = x.last, abs(last) < 0.0005, x.count > 1 { x.removeLast() }
            return x
        }
    }
}
