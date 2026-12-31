# Purl's Word Tangle — App Store screenshots and listing check

Prepared Dec 31, 2026. Nothing is uploaded or submitted; App Store Connect work is Kelvin's. The approved listing copy is
`design-assets/APP-STORE-LISTING.md` (Kelly's file, not edited here).

## How to take consistent screenshots
Launch the app with the argument **`-purlShowcase`** (Xcode scheme → Arguments, or
`xcrun simctl launch booted <bundle id> -purlShowcase`). The app then starts from `AppModel.forLaunch()` with a ready-made
mid-game demo save (worlds 1–3 mostly done, 12-day streak, 1,240 buttons, decorations on the shelves, messages hung, Moonlight owned).
It is kept in memory only and never touches a real save. Without the argument the app behaves normally.
Alfred: make the app's entry point use `AppModel.forLaunch()` instead of `AppModel(store: AppModel.defaultStore())`.

## Sizes Apple asks for (check current requirements in App Store Connect before capturing)
- iPhone 6.9": 1320 × 2868 (or 1290 × 2796) — required
- iPhone 6.5": 1284 × 2778 — used if 6.9" is not supplied
- iPad 13": 2064 × 2752 — required because the app supports iPad

## Shot list (matches the approved screenshot order; captions are live text added by the store art, never baked into the game)
| # | Screen and state | Caption (approved) |
|---|---|---|
| 1 | A Worlds level mid-solve in Woolly Hollow: two rows part-filled, a yarn rope joining matching letters | Yarn joins matching letters |
| 2 | A Secret Message cryptogram mid-solve with the icon key showing | Crack the secret messages |
| 3 | Home with decorations placed and Purl in her basket, Moonlight corner visible | Decorate Purl's home |
| 4 | World Map: three open patches with stars, four locked padlocks | 7 worlds, all free |
| 5 | Daily screen: today's card, 12-day streak, ladder on day 3 | A new puzzle every day |
| 6 | Store or the buttons balance with the shop shelf | Earn buttons as you play |
Extra if there is room: the title page (cloud placard, Purl waving), and an iPad landscape level (board left, keys right).
Take each in portrait on iPhone; take 1, 3, 4 and 5 on iPad. Use light mode (the game has one look).

## Listing copy: things the build now disagrees with or leaves out (for Kelly to rule; the approved file is untouched)
1. **"7 handcrafted worlds, 20 levels each"**: each world now has **22 levels** (20 on the path + 2 star-unlock bonus levels, ruled earlier). Either say "22 levels each" or keep "20" and add "plus 2 bonus levels".
2. **Not mentioned yet, now built:** iCloud sync across iPhone and iPad; Game Center achievements and leaderboards; gentle opt-in daily reminders. Suggested extra bullets: "Progress follows you across iPhone and iPad (iCloud)", "Game Center achievements and leaderboards", "Optional, gentle daily reminders".
3. **"Plays fully offline"** is still true for play; iCloud sync and Game Center only work online and are optional. Keep, or say "Plays offline".
4. Keywords field is **98 of 100** characters; adding words means dropping some.
5. Name "Purl's Word Tangle": trademark search still open (RIGHTS-CHECK.md).
