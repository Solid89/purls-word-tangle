import XCTest
@testable import PurlCore

final class SynthTests: XCTestCase {
    func testEveryEffectIsAudibleBoundedAndEnds() {
        for s in Sfx.allCases {
            let x = Synth.render(s)
            XCTAssertGreaterThan(x.count, 1000, "\(s) too short")
            XCTAssertLessThan(x.count, Synth.sampleRate * 5, "\(s) too long")
            XCTAssertTrue(x.allSatisfy { $0.isFinite && abs($0) <= 1 }, "\(s) out of range")
            XCTAssertGreaterThan(x.map { abs($0) }.max() ?? 0, 0.02, "\(s) silent")
        }
    }

    func testPutClimbsTheScale() {
        // a later letter in a run is a higher note: its first quarter second has more zero crossings
        func crossings(_ i: Int) -> Int {
            let x = Array(Synth.render(.put, index: i).prefix(Synth.sampleRate / 4))
            return zip(x, x.dropFirst()).filter { $0.0 < 0 && $0.1 >= 0 }.count
        }
        XCTAssertGreaterThan(crossings(7), crossings(0))
    }

    func testWavHeaderAndSize() {
        let x = Synth.render(.tap), d = Synth.wav(x)
        XCTAssertEqual(d.count, 44 + x.count * 2)
        XCTAssertEqual(String(decoding: d.prefix(4), as: UTF8.self), "RIFF")
        XCTAssertEqual(String(decoding: d[8..<12], as: UTF8.self), "WAVE")
    }
}
