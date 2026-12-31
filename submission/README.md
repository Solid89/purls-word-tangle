# Submission helpers (Purl's Word Tangle)

Prepared Dec 31, 2026. Nothing here is uploaded or submitted; App Store Connect work is Kelvin's word.

## `APP-STORE-LISTING-FINAL.md`
The listing copy with Kelly's Dec 31 rulings applied (copy only; the approved original in `design-assets/` is untouched).

## `PrivacyInfo.xcprivacy` (for Alfred: add to the app target)
Apple requires a privacy manifest. This one says: no tracking, no tracking domains, **no data collected**, and one
"required reason" API, **UserDefaults (reason CA92.1: the app's own settings and Game Center report state)**.
The code uses UserDefaults in `GameCenterManager.swift` only. If a new library or API is added, re-check this file.

## App Privacy ("nutrition label") answers, as the build stands
- **Data collection:** "Data Not Collected". The game has no accounts, no analytics, no ads, no server of its own.
- **Tracking:** none. No ad SDKs, no third-party SDKs at all.
- **Where data goes:** saves stay on the device and in the player's own iCloud (Key-Value storage). Purchases are handled by Apple.
  Game Center scores and achievements go to Apple's Game Center under the player's own Game Center account.
- **Notifications:** local only (nothing sent from a server).
- **Age rating:** no violence, gambling, user-generated content, web access or contests. Purchases are optional; nothing is behind a paywall.
  Kelly/Kelvin answer the questionnaire; expect 4+.

## Policy text vs the build (Kelly's file `design-assets/POLICIES.md` is untouched)
- It already covers local progress with optional iCloud sync, local notifications, Apple-handled purchases and no third-party analytics.
- **Game Center line, ruled Dec 31:** added to the in-app copy (`Policies.md`); **`design-assets/POLICIES.md` still needs the same line (Kelly's file).** The line: "Game Center: if you are signed in to Game Center, your
  achievements and scores are shared with Apple's Game Center under your Game Center profile. You can turn this off in iOS Settings."
  (Whenever Kelly rules, I re-sync the in-app copy `Policies.md`, as before.)
- The support email is still to be added at submission.
