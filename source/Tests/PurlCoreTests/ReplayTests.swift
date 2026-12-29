import XCTest
@testable import PurlCore

/// Replays the web build's own game rules (recorded by tools/replay-reference.js) move by move
/// and checks the Swift engine reaches the same state every time.
final class ReplayTests: XCTestCase {
    struct Run: Decodable { var w: Int; var lv: Int; var start: UInt32; var acts: [[Act]]; var hashes: [UInt32]; var won: Bool }
    enum Act: Decodable {
        case s(String), n(Int)
        init(from d: Decoder) throws {
            let c = try d.singleValueContainer()
            if let i = try? c.decode(Int.self) { self = .n(i) } else { self = .s(try c.decode(String.self)) }
        }
        var str: String { if case .s(let x) = self { return x }; return "" }
        var int: Int { if case .n(let x) = self { return x }; return 0 }
    }
    struct Fixture: Decodable { var runs: [Run] }

    static func fnv(_ s: String) -> UInt32 {
        var h: UInt32 = 2166136261
        for u in s.utf16 { h ^= UInt32(u); h = h &* 16777619 }
        return h
    }

    /// The same fingerprint format the reference script uses.
    static func fingerprint(_ p: Puzzle) -> String {
        let s = p.state
        let val = s.val.keys.sorted().map { "\($0):\(s.val[$0]!)" }.joined(separator: ",")
        let fixed = s.fixed.sorted().map(String.init).joined(separator: ",")
        let bad = s.bad.sorted().map(String.init).joined(separator: ",")
        let sel = "\(s.sel.w).\(s.sel.i)"
        let cog = s.cogAt.map { "\($0.w).\($0.i)" } ?? "-"
        return [val, fixed, bad, sel, "\(s.used)", "\(s.early)", s.won ? "1" : "0", s.message?.text ?? "", cog, "\(min(s.hist.count, 99))"].joined(separator: "|")
    }

    func testReplayMatchesWebRules() throws {
        let url = try XCTUnwrap(Bundle.module.url(forResource: "replay", withExtension: "json", subdirectory: "Fixtures"))
        let fx = try JSONDecoder().decode(Fixture.self, from: Data(contentsOf: url))
        let content = Content.shared
        var moves = 0, wins = 0
        for run in fx.runs {
            let world = content.worlds[run.w].id
            var p = Puzzle(level: content.level(world: run.w, index: run.lv), world: world)
            XCTAssertEqual(Self.fnv(Self.fingerprint(p)), run.start, "start of \(world) level \(run.lv + 1): \(Self.fingerprint(p))")
            for (n, a) in run.acts.enumerated() {
                switch a[0].str {
                case "put": p.put(Character(a[1].str))
                case "hint": p.hint()
                case "undo": p.undo()
                case "back": p.back()
                case "check": p.check()
                case "stick": p.stick(a[1].str)
                case "tap": p.tap(Cell(a[1].int, a[2].int))
                default: XCTFail("unknown action \(a)")
                }
                moves += 1
                let fp = Self.fingerprint(p)
                if Self.fnv(fp) != run.hashes[n] {
                    XCTFail("\(world) level \(run.lv + 1) step \(n) after \(a.map { $0.str.isEmpty ? String($0.int) : $0.str }): swift state\n\(fp)")
                    break
                }
            }
            if p.state.won { wins += 1 }
            XCTAssertEqual(p.state.won, run.won, "\(world) level \(run.lv + 1) won")
        }
        print("replayed \(fx.runs.count) levels, \(moves) moves, \(wins) wins")
    }
}
