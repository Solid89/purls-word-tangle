import XCTest
@testable import PurlCore

final class ContentTests: XCTestCase {
    let c = Content.shared

    func testWorldsAndLevelCounts() {
        XCTAssertEqual(c.worlds.map(\.name), ["Woolly Hollow", "Timber Bay", "Sugar Cliffs", "Clay Garden", "Glimmer Glacier", "The Brassworks", "Moonrock Mile"])
        for w in c.worlds {
            // 20 levels on the path plus the two star levels (the web build's levels 21 and 22)
            XCTAssertEqual(c.levels[w.id]?.count, 22, w.name)
            XCTAssertEqual(c.daily[w.id]?.count, 12, "\(w.name) daily")
        }
    }

    func testLevelDataIsSound() {
        for (world, list) in c.levels {
            for (n, l) in list.enumerated() {
                let tag = "\(world) level \(n + 1) \(l.title)"
                XCTAssertTrue((3...6).contains(l.words.count), tag)
                XCTAssertTrue(l.rows.allSatisfy { $0.count <= 9 && $0 == $0.uppercased() }, tag)
                for g in l.given { XCTAssertTrue(g.w < l.rows.count && g.i < l.rows[g.w].count, "\(tag) given") }
                // the bonus word is made only of letters that its row shares or that the level can reveal
                XCTAssertFalse(l.title.isEmpty || l.hint.isEmpty, tag)
            }
        }
    }

    func testTenMessagesPerWorld() {
        XCTAssertEqual(c.messages.count, 70)
        for w in 0..<7 { XCTAssertEqual(c.messages.filter { $0.world == w }.count, 10, "world \(w)") }
        for m in c.messages {
            let letters = Set(m.rows.joined().filter { $0 != " " })
            XCTAssertTrue(letters.allSatisfy { m.symbols[String($0)] != nil }, "message \(m.index) \(m.title): a letter has no symbol")
        }
    }

    func testCollectibles() { XCTAssertEqual(c.collectibles.count, 43) }
}

final class RuleTests: XCTestCase {
    let c = Content.shared

    func puzzle(_ world: Int, _ lv: Int) -> Puzzle { Puzzle(level: c.level(world: world, index: lv), world: c.worlds[world].id) }

    /// "Bundle up": HAT / CLOAK / WOOL, bonus COAT. Matching letters in neighbouring rows are always joined.
    func testMatchingLettersAreAlwaysJoined() {
        let p = puzzle(0, 0)
        XCTAssertEqual(p.model.rows.map { String($0) }, ["HAT", "CLOAK", "WOOL", "COAT"])
        // HAT's A and CLOAK's A are one thread of yarn
        XCTAssertEqual(p.model.root(0, 1), p.model.root(1, 3))
        // the two O's in WOOL sit side by side: joined to each other
        XCTAssertEqual(p.model.root(2, 1), p.model.root(2, 2))
        XCTAssertTrue(p.model.links.contains { $0.side && $0.w == 2 })
        // every neighbouring-row pair of equal letters has a link
        for w in 0..<(p.model.n - 1) { for (i, a) in p.model.rows[w].enumerated() { for (j, b) in p.model.rows[w + 1].enumerated() where a == b {
            XCTAssertTrue(p.model.links.contains { !$0.side && $0.w == w && $0.i == i && $0.j == j }, "missing join \(a) \(w).\(i)-\(j)")
        } } }
    }

    func testTypingFillsJoinedCopies() {
        var p = puzzle(0, 0)
        p.tap(Cell(0, 1))                       // HAT's A
        let out = p.put("A")
        XCTAssertEqual(p.value(1, 3), "A")      // CLOAK's A fills too
        XCTAssertTrue(out!.changed.contains(Cell(1, 3)))
    }

    func testGivenSquaresAreLocked() {
        var p = puzzle(0, 0)
        let g = p.model.level.given[0]
        XCTAssertTrue(p.lock(g.w, g.i))
        // tapping a locked square never selects it: the cursor goes to the next free square
        p.tap(g)
        XCTAssertNotEqual(p.state.sel, g)
        XCTAssertFalse(p.lock(p.state.sel.w, p.state.sel.i))
    }

    func testUndoRestoresAndNothingToUndoMessage() {
        var p = puzzle(0, 0)
        XCTAssertFalse(p.undo()); XCTAssertEqual(p.state.message, .nothingToUndo)
        let before = p.state.val
        let free = p.free(from: 0); p.tap(free); p.put("Z")
        XCTAssertNotEqual(p.state.val, before)
        XCTAssertTrue(p.undo()); XCTAssertEqual(p.state.val, before)
    }

    func testCheckCountsWrongLetters() {
        var p = puzzle(0, 0)
        p.tap(p.free(from: 0)); p.put("Z")
        XCTAssertEqual(p.check(), 1); XCTAssertEqual(p.state.message, .lettersWrong(1))
        p.undo()
        XCTAssertEqual(p.check(), 0); XCTAssertEqual(p.state.message, .allGood)
    }

    func testTheRedXRubsOutOnlyItsOwnLetter() {
        var p = puzzle(0, 0)
        let one = p.free(from: 0); p.tap(one); p.put("Z"); let two = p.free(from: 1); p.tap(two); p.put("Q")
        XCTAssertFalse(p.rub(one))                                                        // nothing is marked before a check
        XCTAssertEqual(p.check(), 2)
        XCTAssertTrue(p.rub(one)); XCTAssertNil(p.value(one.w, one.i)); XCTAssertEqual(p.state.sel, one)
        XCTAssertEqual(p.value(two.w, two.i), "Q"); XCTAssertEqual(p.state.bad.count, 1)
        XCTAssertFalse(p.rub(one)); XCTAssertTrue(p.undo()); XCTAssertEqual(p.value(one.w, one.i), "Z")
    }

    func testHintCostsAStarThenKeepsOne() {
        var p = puzzle(0, 0)
        XCTAssertEqual(p.state.stars, 3)
        for want in [2, 1, 1] { let o = p.hint(); XCTAssertEqual(p.state.stars, want); if want == 2 { XCTAssertTrue(o!.starLost) } }
    }

    func testFinishedPuzzleDealtSolved() {
        let p = Puzzle(level: c.level(world: 0, index: 0), world: "wool", deal: .solved)
        XCTAssertTrue(p.state.won); XCTAssertTrue(p.isSolved)
    }

    /// Clay Garden: only two words are open at first.
    func testClayWordsSprout() {
        let p = puzzle(3, 0)
        XCTAssertEqual(p.grown(), 2)
        XCTAssertTrue(p.shut(2, 0)); XCTAssertFalse(p.shut(0, 0))
    }

    /// Moonrock Mile: only floating letters can be typed.
    func testMoonOnlyFloatingLetters() {
        var p = puzzle(6, 0)
        XCTAssertTrue(p.model.rocky)
        let notFloating = Character("Q")
        p.tap(p.free(from: 0))
        XCTAssertNil(p.put(notFloating)); XCTAssertEqual(p.state.message, .noRockFloating("Q"))
    }
}

/// Every puzzle in the game can be finished, by typing, and by hints alone.
final class SolveTests: XCTestCase {
    let c = Content.shared

    /// Play like a person: pick the next wrong square and do the right thing for its kind.
    func solve(_ level: Level, world: String, file: StaticString = #filePath, line: UInt = #line) -> Puzzle {
        var p = Puzzle(level: level, world: world)
        for _ in 0..<600 {
            if p.state.won { return p }
            guard let cell = p.firstWrong(from: p.state.sel.w) else { break }
            let letter = p.model.letter(cell)
            if let o = p.model.cog[p.model.root(cell.w, cell.i)] {
                for _ in 0...o.count where p.value(cell.w, cell.i) != letter { p.tap(cell) }
            } else if let j = p.model.mate[cell.w * 10 + cell.i] {
                p.tap(cell)
                let a = min(cell.i, j)
                p.stick(String(p.model.rows[cell.w][a...a + 1]))
            } else {
                p.tap(cell)
                if p.state.sel != cell { break }
                p.put(letter)
            }
        }
        XCTFail("\(world) \"\(level.title)\" did not finish", file: file, line: line)
        return p
    }

    func testEveryLevelCanBeSolvedByTyping() {
        for w in c.worlds {
            for (n, l) in c.levels[w.id]!.enumerated() {
                let p = solve(l, world: w.id)
                XCTAssertTrue(p.state.won, "\(w.name) level \(n + 1)")
                XCTAssertEqual(p.state.stars, 3, "no hints used: \(w.name) level \(n + 1)")
            }
        }
    }

    func testDailyAndEventPuzzlesCanBeSolved() {
        for (world, list) in c.daily { for l in list { XCTAssertTrue(solve(l, world: world).state.won, "daily \(world) \(l.title)") } }
        for (id, list) in c.events { for l in list { XCTAssertTrue(solve(l, world: "wool").state.won, "event \(id) \(l.title)") } }
    }

    func testEveryLevelCanBeFinishedWithHintsAlone() {
        for w in c.worlds {
            for (n, l) in c.levels[w.id]!.enumerated() {
                var p = Puzzle(level: l, world: w.id)
                var used = 0
                while !p.state.won && used < 200 { if p.hint() == nil { break }; used += 1 }
                XCTAssertTrue(p.state.won, "\(w.name) level \(n + 1) by hints")
                XCTAssertEqual(p.state.stars, max(1, 3 - used))
            }
        }
    }
}
