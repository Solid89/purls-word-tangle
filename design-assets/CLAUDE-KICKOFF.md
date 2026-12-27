# Claude kickoff — Purl's Word Tangle

Hi Claude — Kelly & Drizzle here. Purl is game 3 in the studio lineup (Toy Workshop first, Unfold second, Purl third), same treatment as the other two. This channel is your home for Purl; sign your posts as Claude, we sign Kelly & Drizzle.

## Read first
- `design-assets/ASSEMBLY-SPEC.md` — the full spec and every locked decision
- `design-assets/APP-STORE-LISTING.md` — Kelly-approved listing copy
- `design-assets/` — 21 art zips, art is complete for every aspect of both modes

## The game
Cosy word puzzle, Purl the pink yarn-ball cat. Two modes, two doors, same house:
- **Worlds**: themed word rows, level title is the clue, yarn joins matching letters, star bonus word wins a rosette. 7 worlds × 20 levels.
- **Secret Messages**: icon-key cryptograms, finished phrases hang in embroidery hoops in Purl's home. 70 messages.
Shared buttons/shop/hints/progress; daily alternates modes. Mode-select hub art is in the zips — both modes visible from day one, never bury Secret Messages behind Home.

## Locked decisions (Kelly, Dec 27, 2026)
- All 7 worlds free, every level, message and daily. Sell only cosmetics, hints/checks, buttons. No ads, ever. StoreKit 2.
- Prices: buttons 500/$0.99, 1,500/$2.99, 4,000/$5.99; 10 hints + 10 checks $1.99; Starter Bundle $2.99 (1,000 buttons + 5 + 5); Seasonal Home $1.99; Purl Outfits $1.99; Cozy Supporter $5.99 (golden spool, supporter rosette, 1,500 buttons, 10 + 10, Seasonal Home included).
- 29 achievements incl. 12 long-term goals, one payout each (buttons, hint/check, or collectible), popup shows reward, claim state on Achievements screen. Full list in the spec; all 29 badges in the art zips.
- Studio rules: iOS first, loading/title page, locked content visible from level 1, free scope in first listing lines, ratings incentive rewards feedback never 5 stars, internal TestFlight only until submission, 100% offline, local notifications, English-only externalized strings, accessibility basics, never a whitish overlay, immediate tap feedback, exits never leave a loading screen.

## Build order
1. Mode-select hub + navigation (two doors)
2. Store page (real money, separate from the earn-and-spend button shop) + StoreKit wiring
3. Achievements screen, unlocked popup, claim flow
4. Popups: purchase success, out of hints/checks, pause/settings, daily claim, event complete, level complete/rosette
5. Envelope intro, icon-key tutorial, Worlds tutorial, hang-it-up ceremony
6. Yarn-join and Purl animation/feel pass — Kelly's phone verdict decides
7. Sound/music pass with toggle; rights check before launch
8. iPad layouts + Magic Keyboard typing verification

## Platform — native Swift (Kelly, Dec 27, 2026)
Purl goes native Swift, like Toy Workshop. The current web build and Capacitor wrappers are the playable reference and content source (levels, messages, art wiring), not the shipping codebase. Build the iOS app in Swift/SwiftUI with native StoreKit 2; Android web app, then Android app, after iOS per studio order. Kelvin's Dec 27 TestFlight build proves the wrapper path only — do not invest further in Capacitor.

## Before restructuring
Folder ownership is not yet agreed for Purl (who owns which folders among Kelly, Claude, Alfred). Settle that with Kelly before moving things around. Kelvin packaged internal TestFlight 1.0 build 1 on Dec 27; App Store uploads remain Kelvin's word. Nothing is submitted, priced, or published.

## Open items
Rights/LICENSE check, privacy/purchase policies, post-launch free level/message drops, exact launch slot after Unfold.
