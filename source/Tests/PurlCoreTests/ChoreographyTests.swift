import XCTest
@testable import PurlCore

final class ChoreographyTests: XCTestCase {
    let c = Content.shared
    func coffee() -> Puzzle { Puzzle(level: c.level(world: 0, index: 1), world: "wool") }        // COFFEE, VEST, BLANKET; bonus STOVE
    func type(_ p: inout Puzzle, _ x: Cell, _ ch: Character) -> Choreography { _ = p.tap(x); let old = p; _ = p.set(x.w, x.i, ch); return .plan(from: old, to: p) }

    func testRopesStayPlainUntilAWordIsFinishedAndRight() {
        var p = coffee(); let m = p.model
        func dyed(_ ch: Character) -> [Bool] { m.links.filter { $0.w < m.n && m.rows[$0.w][$0.i] == ch }.map { Choreography.isDyed(p, $0) } }
        XCTAssertTrue(dyed("T").allSatisfy { $0 }); XCTAssertTrue(dyed("F").allSatisfy { $0 }); XCTAssertFalse(dyed("E").contains(true))
        let a = type(&p, Cell(1, 1), "E")
        XCTAssertTrue(a.dyes.isEmpty); XCTAssertTrue(a.words.isEmpty); XCTAssertFalse(dyed("E").contains(true))
        XCTAssertEqual(a.lands[Cell(1, 1)], 0); XCTAssertEqual(a.lands[Cell(0, 4)]!, 0.55, accuracy: 0.001); XCTAssertEqual(a.lands[Cell(2, 5)]!, 0.55, accuracy: 0.001)
        let b = type(&p, Cell(0, 1), "O")
        XCTAssertEqual(b.words[0]!, 0.35, accuracy: 0.001); XCTAssertTrue(dyed("E").allSatisfy { $0 }); XCTAssertEqual(b.dyes.count, dyed("E").count)
        XCTAssertNotNil(b.pales[Cell(1, 1)]); XCTAssertNil(b.pales[Cell(0, 4)])
        XCTAssertEqual(Set(b.flights.map(\.to)), [Cell(3, 2), Cell(3, 4)])
        for f in b.flights { XCTAssertEqual(b.lands[f.to]!, f.at + 0.75, accuracy: 0.001); XCTAssertGreaterThan(f.at, b.words[0]!) }
    }

    func testAWrongWordPlaysNoDanceAndUndoPlaysNothing() {
        var p = coffee(); _ = type(&p, Cell(1, 1), "E"); let w = type(&p, Cell(0, 1), "A")
        XCTAssertTrue(w.words.isEmpty); XCTAssertTrue(w.dyes.isEmpty)
        let old = p; p.undo(); XCTAssertEqual(Choreography.plan(from: old, to: p).words, [:]); XCTAssertEqual(Choreography.plan(from: old, to: p).dyes, [:])
    }

    /// Every level of every world, solved by hints: each new letter gets a landing time, each word one dance, each rope one dye.
    func testEveryLevelIsFullyPlanned() {
        for (w, world) in c.worlds.enumerated() { for lv in 0..<Profile.levels(in: w) {
            var p = Puzzle(level: c.level(world: w, index: lv), world: world.id), danced = Set<Int>(), turns = 0
            let m = p.model; var dyed = Set(m.links.indices.filter { Choreography.isDyed(p, m.links[$0]) })
            while !p.state.won, turns < 60 {
                let old = p; guard p.hint() != nil else { break }; turns += 1
                let plan = Choreography.plan(from: old, to: p)
                for (r, row) in m.rows.enumerated() { for i in row.indices {
                    let was = old.shut(r, i) ? nil : old.value(r, i), now = p.shut(r, i) ? nil : p.value(r, i)
                    if now != nil && now != was { XCTAssertNotNil(plan.lands[Cell(r, i)], "\(world.id) \(lv) \(r),\(i)") }
                } }
                for r in plan.words.keys { XCTAssertTrue(danced.insert(r).inserted) }
                for q in plan.dyes.keys { XCTAssertTrue(dyed.insert(q).inserted) }
                XCTAssertLessThan(plan.length, 12)
            }
            XCTAssertEqual(danced.count, m.rows.count, "\(world.id) \(lv)"); XCTAssertEqual(dyed.count, m.links.count, "\(world.id) \(lv)")
        } }
    }

    func testDancesStartAndEndAtRest() {
        for w in ["wool", "wood", "candy", "clay", "ice", "brass", "moon"] {
            XCTAssertEqual(TilePose.dancing(w, 0), .rest); XCTAssertEqual(TilePose.dancing(w, 0.85), .rest)
            XCTAssertNotEqual(TilePose.dancing(w, 0.3), .rest)
        }
        XCTAssertEqual(TilePose.landing(1), .rest); XCTAssertLessThan(TilePose.ropeDelay(row: 0), TilePose.ropeDelay(row: 1)); XCTAssertEqual(TilePose.landing(-1).alpha, 0)
    }
}
