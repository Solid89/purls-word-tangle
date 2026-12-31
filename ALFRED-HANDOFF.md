# Handoff for Alfred (everything outside `ios/`)

Written by Claude. Generated from the files in the repo on Dec 30; if it disagrees with the code, the code wins.

## Where things are
- Game logic and all screens are a Swift package in `source/`: `PurlCore` (rules, saves, store catalog; no UI) and `PurlUI` (SwiftUI screens).
- `swift test` from `source/` runs the logic tests. UI files are guarded with `#if canImport(SwiftUI)`, so the Mac CI (`.github/workflows/purl-swift.yml`) is the only thing that compiles them.
- You own `ios/` only. Please don't edit anything else; ask in Slack #purl instead.

## Art, as named in `source/Sources/PurlUI/Resources/` (transparent PNGs, all drawn by Kelly and Drizzle)
Each is loaded by name with `Pic("name")`, which draws a plain fallback if a file is missing. The 43 collectibles are `c-<id>.png` in the same folder (ids from `collectibles.json`); I left them out of the list below.

- **Tiles, keys, buttons:** `button-check`, `button-coin`, `button-hint`, `button-undo`, `key-backspace`, `key-normal`, `key-used`, `tile-gold`, `tile-normal`, `tile-selected`, `tile-star`, `tile-wrapped`
- **Ropes:** `rope-blue`, `rope-gold`, `rope-green`, `rope-knot`, `rope-orange`, `rope-pink`, `rope-purple`, `rope-red`, `rope-teal`
- **Stars, path, nodes:** `node-bonus`, `node-current`, `node-done`, `node-locked`, `path-button`, `path-tile`, `star-empty`, `star-full`
- **Map:** `map-board`, `map-compass`, `map-ribbon`, `patch-blue`, `patch-gold`, `patch-green`, `patch-locked`, `patch-pink`, `patch-purple`, `patch-teal`
- **Home:** `home-room`, `hoop-blank`, `hoop-flower`, `hoop-heart`, `hoop-paw`, `hoop-star`, `pouf-yellow`, `purl-cheer`, `purl-placard`, `purl-rug`, `purl-sleep`, `shelf-unit`
- **Hub icons:** `icon-daily`, `icon-home`, `icon-map`, `icon-worlds`

## Store product IDs (`StoreCatalog` in `source/Sources/PurlCore/Store.swift`)
Prefix every ID with `com.gettribune.purl.`. Prices are the listed US prices only; the store shows local prices from StoreKit. Nothing is submitted or priced in App Store Connect yet; that is Kelvin's word.

| ID | Name | Kind | Listed |
|---|---|---|---|
| `com.gettribune.purl.buttons.500` | 500 Buttons | consumable | $0.99 |
| `com.gettribune.purl.buttons.1500` | 1,500 Buttons | consumable | $2.99 |
| `com.gettribune.purl.buttons.4000` | 4,000 Buttons | consumable | $5.99 |
| `com.gettribune.purl.hintscheck.10` | 10 Hints + 10 Checks | consumable | $1.99 |
| `com.gettribune.purl.starter` | Starter Bundle | non-consumable | $2.99 |
| `com.gettribune.purl.pack.seasonalhome` | Seasonal Home | non-consumable | $1.99 |
| `com.gettribune.purl.pack.outfits` | Purl Outfits | non-consumable | $1.99 |
| `com.gettribune.purl.supporter` | Cozy Supporter Bundle | non-consumable | $5.99 |

Restore Purchases is on the Store and Settings screens. It restores the cosmetics and badges of the one-time products (buttons and hints are never given twice).

## Not in the repo, on purpose
Signing keys, passwords, the support email (added at submission), and anything about the people involved.

## iCloud save sync (for the Xcode project in `ios/`)
- The app mirrors the save to **iCloud Key-Value** (`NSUbiquitousKeyValueStore`, key `purl.profile.v2`, a few KB). Merging is in `PurlCore/ProfileMerge.swift`: counters keep the higher value, collections are unions, settings follow the newest save. Nothing is ever lowered or lost.
- **Needed in the app target:** the *iCloud* capability with **Key-value storage** (entitlement `com.apple.developer.ubiquity-kvstore-identifier`, value `$(TeamIdentifierPrefix)$(CFBundleIdentifier)`). Without it the game still works and saves locally; it just doesn't sync.
- Test on two devices signed into the same iCloud account (TestFlight): play on one, open on the other.

## Game Center (App Store Connect + Xcode)
- **Capability:** add *Game Center* to the app target (entitlement `com.apple.developer.game-center`). The game signs in quietly and never waits on it; if the player is signed out nothing is shown.
- **Leaderboards (3, all classic, score format Integer, sort High to Low, best score):**
  - `com.gettribune.purl.lb.totalstars` — Total stars
  - `com.gettribune.purl.lb.beststreak` — Longest daily streak
  - `com.gettribune.purl.lb.levels` — Levels completed
- **Achievements (29):** one per in-game achievement, ID `com.gettribune.purl.ach.<id>`, percentage-based (0–100). The in-game list, titles and goals are in `source/Sources/PurlCore/Achievements.swift`; the ids are: first-stitch, bonus-first, rosette-collector, rosette-royalty, secret-keeper, full-wall, every-message, woolly-hollow-done, seven-worlds, star-stitcher, perfect-quilt, three-days, week-of-purl, home-sweet-home, decorator, no-help-needed, winter-week, hundred-rosettes, every-rosette, perfect-world, perfect-everything, thirty-days, hundred-dailies, year-of-seasons, button-jar, big-spender, full-house, collector, unaided. Titles and descriptions can be copied from that file; points and art are your call.
- Reporting rules (`PurlCore/GameCenterPlan.swift`, tested): an achievement is reported as soon as it is *reached* (not when its prize is claimed); only new or higher values are ever sent.
