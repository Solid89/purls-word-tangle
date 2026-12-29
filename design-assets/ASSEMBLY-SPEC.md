# Purl's Word Tangle — Assembly Spec for Claude

Written Dec 27, 2026 by Drizzle. Kelly's decision that day: Purl is game 3 in the App Studio lineup, same treatment as Toy Workshop and Unfold. Single starting point for the App Store build. Companions: Toy Workshop's spec in Solid89/toy-workshop-play, Unfold's in Solid89/Unfold.

## Direction

Cozy handmade word puzzle. Purl, a pink yarn-ball cat, is the mascot in every world. Stitched fabric, embroidery hoops, quilt patches, buttons, spools and yarn everywhere; chunky tactile tiles with dashed stitching; warm cream cards over knitted teal. Calm and tactile — distinct from Toy Workshop's chunky toy playfulness and Unfold's serene paper craft.

## Platform — native Swift (Kelly, Dec 27, 2026)

Purl goes native Swift/SwiftUI like Toy Workshop, native StoreKit 2. Web build + Capacitor wrappers are reference/content source only; Kelvin's Dec 27 TestFlight build proves the wrapper path, no further Capacitor investment. Android web app, then Android app, after iOS.

## Two modes — two doors, same house (Kelly, Dec 27, 2026)

Regular mode and secret-message cryptogram mode are distinct rooms in one house: a mode-select hub with two big stitched cards (Worlds / Secret Messages) so both modes are visible from day one. Regular keeps the bright board, yarn and world path, rosette as its celebration. Cryptogram leans into envelope, embroidery hoop and deeper teal, phrase stitching in letter by letter, hang-it-up ceremony as its celebration. Shared underneath: buttons, shop, hints/checks, achievements, progress, Purl's home (both modes decorate it). Daily alternates modes. Never split currency or progress between modes; never bury secret messages behind Home.

## Core loop (already built)

- Every row is a word; the level title is the clue ("Bundle up": HAT / CLOAK / WOOL).
- Yarn joins every pair of matching letters; filling one fills its joined copies.
- Star squares spell the bonus word at the bottom; solving it first wins a rosette and extra buttons.
- Secret messages: icon-key cryptograms ("Who pulled the first thread?") that hang in embroidery hoops in Purl's home, 10 per world.
- Buttons are the soft currency, earned from levels/messages/daily, spent decorating Purl's home in her shop.
- 7 worlds on a quilt world map (Woolly Hollow first, 22 levels: 20 main + 2 star-unlock bonus, Kelly Dec 29, 2026), winding level path with collectible silhouettes, daily streak + 7-day bonus ladder, limited-time events (Winter Week), hints / checks / undo, how-to-play.

## Hard rules

- Never a whitish/pale overlay, wash, gloss, or backing panel over artwork, in any state including pressed/hover. (Kelly, Dec 22, 2026.)
- All text and numbers dynamic; nothing baked in.
- Immediate tap feedback everywhere; a tap showing nothing is unacceptable. Exits never leave a loading screen.
- States distinguishable by shape/icon, not color alone. Locked content visible from level 1.
- Kelly's phone verdict decides feel/fidelity; builder verification is not his confirmation. Next-fix options after every update.

## Inventory — Solid89/purls-word-tangle, main (checked Dec 27, 2026)

Playable web build (GitHub Pages), Claude commits through Dec 25, 2026 (bc3157b).

- `index.html` + `game.js`: the full game. Installs and plays offline (manifest + service worker); progress transfer between devices by code.
- `img/`: art for all 7 world materials (wool, wood, candy, clay, ice, brass, moon) — boards, buttons, letters, maps, home walls — plus ~49 collectibles, icon-key sets, loading art.
- `audio/`: lofi.mp3, lofi2.mp3.
- `icons/`: app icons incl. round 512. `apps/store/`: Play icon 512.
- `apps/`: Capacitor iOS + Android wrappers; `npm run sync` puts the current game into both. Signing key stays out of the repo.

## Studio decisions (override mockups)

Kelly decided Dec 27, 2026. Kelvin agreed the Toy Workshop/Unfold set Dec 26; Purl joining the lineup still needs Kelvin/Alfred brought in. Agreement submits/prices/publishes nothing.
- **All 7 worlds free** — every level, secret message, and the daily. Monetization is cosmetics, hints/checks, and buttons only. (Kelly, Dec 27, 2026, over the world-pack shape.)
- Bundle lineup and prices (Kelly, Dec 27, 2026): Buttons 500/$0.99, 1,500/$2.99, 4,000/$5.99; Hints+Checks 10 of each/$1.99; Starter Bundle $2.99 (1,000 buttons + 5 hints + 5 checks); cosmetic packs $1.99 each (Seasonal Home, Purl Outfits — new art, nothing existing gated); Cozy Supporter Bundle $5.99 (golden spool collectible, supporter rosette, 1,500 buttons, 10 hints + 10 checks, Seasonal Home pack included). Priced against the earn economy (shop items 150–800 buttons, message +55, daily 20–60) so paid buttons help without emptying the shop.
- No ads, ever. Native StoreKit 2 only. Ratings incentive: reward feedback/opening, never 5 stars.
- Free scope stated in the first listing lines: all worlds free.
- Platform: iOS first, then Android web app, then Android app. Loading/title page (loading art exists).
- Technical v1, same as the other games: iOS 18.0 floor, universal iPhone+iPad (portrait iPhone, both iPad), Apple crash reports (no Sentry), English-only strings externalized, accessibility basics incl. colorblind-safe letter joins (yarn color is never the only signal), 100% offline (daily local-seeded), local notifications only, internal TestFlight until submission, local-first saves + iCloud Key-Value (no Game Center), no custom analytics — App Store Connect aggregate stats only, studio-wide (Kelly, Dec 28, 2026), no ATT.
- Achievements pay ONE payout each: buttons, a hint/check, or a collectible. Popup shows reward; claim state on Achievements screen. List approved by Kelly Dec 27, 2026 (17): First Stitch (finish level 1, 50 buttons); Bonus First (first rosette, 1 hint); Rosette Collector (10 rosettes, 150 buttons); Rosette Royalty (50 rosettes, teddy collectible); Secret Keeper (first message hung, 100 buttons); Full Wall (10 messages in a world, spool collectible); Every Message (all 70, trophy collectible); Woolly Hollow Done (finish world 1, 200 buttons); Seven Worlds (finish every world, castle collectible); Star Stitcher (100 stars, 2 checks); Perfect Quilt (every star, 500 buttons); Three Days Running (3-day streak, 1 check); A Week of Purl (7-day streak, 150 buttons); Home Sweet Home (first decoration, 50 buttons); Decorator (own 8 decorations, sunflower collectible); No Help Needed (10 levels no hints, 2 hints); Winter Week (finish a seasonal event, snowman collectible). Collectible payouts use existing repo art. Long-term goals added by Kelly Dec 27, 2026 (12 more, 29 total, shown in their own section below the main set): Hundred Rosettes (100 rosettes, 500 buttons); Every Rosette (rosette on every level, golden collectible); Perfect World (every star+rosette in one world, 300 buttons); Perfect Everything (all 7 worlds, rocket collectible); Thirty Days Running (30-day streak, 5 hints); A Hundred Dailies (100 daily puzzles, 500 buttons); A Year of Seasons (4 seasonal events, gramophone collectible); Button Jar (earn 10,000 buttons lifetime, 500 buttons); Big Spender (spend 5,000 decorating, gumball collectible); Full House (own every decoration, 500 buttons); Collector (every collectible, UFO collectible); Unaided (50 levels no hints, 5 checks).
- Launch staggered: Toy Workshop first, Unfold 4–8 weeks later, Purl third.

## Open decisions (Kelly, one at a time)

- Slack home for Claude on Purl (Toy Workshop and Unfold each have a channel; Purl has none yet).
- Folder ownership/push arrangement with Claude and Alfred, as with Unfold.

## Assembly work

1. Store page (real-money) in the stitched style: bundles, owned seals, restore purchases, privacy/terms. Purl's button shop stays the earn-and-spend shop; keep the two clearly separate.
2. Achievements screen + unlocked popup with one-payout claim flow.
3. Popups: purchase success, out of hints/checks, pause/settings, daily reward claim, event complete.
4. Yarn-join animation and letter-fill feel; Purl idle/celebration animation. Prototype and get Kelly's phone verdict early.
5. Sound/music pass: stitch, yarn pull, button clink, rosette chime; music toggle. Two lofi tracks exist.
6. App Store screenshots and listing copy, free scope in the first lines.
7. iPad layouts verified on device; Magic Keyboard typing supported.

## New art (Kelly supplied Dec 27, 2026, held locally pending upload)

Batch 1 (6 zips): achievements mockup + 17-badge sheet, store mockup + asset sheet, 4 popups (achievement unlocked, purchase success, out of hints, pause/settings), cosmetic packs (12 seasonal home decorations, 8 Purl outfits), 6 App Store images, 6 iPad layouts.
Batch 2, two-doors follow-up (6 zips): mode-select hub mockup + both door assets, secret-message envelope intro storyboard + envelope/hoop assets, icon-key tutorial storyboard, hang-it-up ceremony storyboard + 7 world hoop frames, 12 long-term badges (completing all 29), cryptogram gameplay App Store image. Badge sheets and hub mockup visually verified Dec 27: 12/12 long-term badges, hub is literally two stitched doors with Purl between them.

## Sound — parked (Kelly, Dec 28, 2026)
Music is not working in the app (repo has lofi.mp3/lofi2.mp3); sound effects are fine for now. Sound/music direction decision deferred until audio is fixed in the Swift build. Rights check on the lofi tracks still gates launch.

## Post-launch free drops (Kelly, Dec 28, 2026)
New world (22 levels: 20 main + 2 star-unlock, new material) + 10 secret messages every 6 weeks, all free; seasonal events (5 levels: Spring Stitch, Summer Fair, Autumn Harvest, Winter Week) between drops. Each drop adds one collectible set and may pair a cosmetic pack; cosmetics remain the only paid layer. Bank first two drops before launch.

## Known gaps

- No achievements, real-money store, or purchase popups yet (checked in repo/screenshots Dec 27).
- Content depth: 7 worlds x 22 levels + 10 messages each is finite; plan scheduled level/message drops after launch, all free.
- Rights/LICENSE open, as with both other games.

## Build order

Native Swift/SwiftUI port first (Kelly, Dec 28, 2026 — web/Capacitor is reference/content only; do not build store or achievements on the retiring web build) → store + bundles → achievements → popups/settings → animation/feel pass → sound/music → screenshots/listing → TestFlight via Kelvin.

## Reporting

GitHub: read comments, add explanatory comments/descriptions to anything added. Both push main pulling first. App Store uploads remain Kelvin's word. Any Claude-owned App Studio board item must also go to Claude's Slack channel once one exists — Claude cannot see the Space.
