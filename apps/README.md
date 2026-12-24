# The phone apps

One iPhone app (`ios`) and one Android app (`android`), both made from the game in the folder above with [Capacitor](https://capacitorjs.com). Nothing in the game is copied by hand: `npm run sync` puts the current game into both.

    npm ci
    npm run sync

- **Android:** `cd android && ./gradlew assembleRelease` for a file to install, `bundleRelease` for Google Play. The signing key is not in this folder; it is read from `android/keystore.properties`.
- **iPhone:** open `ios/App/App.xcodeproj` in Xcode on a Mac, choose your team under Signing, then Run or Archive.

Raise the version before each release: `versionCode` and `versionName` in `android/app/build.gradle`, `CURRENT_PROJECT_VERSION` and `MARKETING_VERSION` in the Xcode project.
