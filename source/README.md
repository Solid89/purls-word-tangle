# source/ — Purl's Word Tangle, native Swift

Owned by Claude. Alfred owns `ios/` only; Kelly & Drizzle own `design-assets/`. The web build (`index.html`, `game.js`, `apps/`) is a frozen reference: nothing here edits it.

## What is here (batch 1)

`PurlCore` is a Swift package with **no UI and no Apple-only frameworks**, so it builds and tests on Linux and macOS. The SwiftUI app imports it.

| Path | What |
|---|---|
| `Sources/PurlCore/Content.swift` | Codable models and the loader for the game's content |
| `Sources/PurlCore/Resources/*.json` | Worlds, levels, daily puzzles, events, 70 messages, collectibles, web-build economy numbers. Data-driven so a free drop (new world + 10 messages) is a data change |
| `Sources/PurlCore/PuzzleModel.swift` | The shape of one puzzle: rows, yarn joins (matching letters in neighbouring rows are always joined), cogs, ice, candy pairs, seeds, rocks |
| `Sources/PurlCore/Puzzle.swift` | The rules: typing, tapping, hints, checks, undo, backspace, bonus-letter drops, shared bonus word, stars |
| `tools/extract-content.js` | Re-derives the JSON from the web build's `game.js` |
| `tools/replay-reference.js` | Drives the **original web rules** with seeded random play and records a fingerprint after every move |
| `Tests/PurlCoreTests/` | Content checks, rule tests, solve-every-level tests, and the replay test that must match the web rules move for move |

## Run the tests

```
cd source && swift test
```

(Swift 6.x. On Linux, install the toolchain from swift.org; on a Mac, Xcode 16+ is enough.)

## Not yet ported (later batches)

Cryptogram (secret message) engine; save/progress/economy; daily scheduling; achievements; store (StoreKit 2); every SwiftUI screen. The message JSON keeps the web build's world-specific fields raw (`extra`) until the cryptogram engine is ported.
