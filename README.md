# Door Scan

A Flutter app (Material 3).

The Build Apps sandbox has no Flutter SDK, so this project is checked and built by GitHub Actions
(`.github/workflows/flutter.yml`): `flutter analyze`, `flutter test`, a debug APK and a web build, uploaded as
artifacts. Put the project on GitHub from the Git panel (or ask the agent) and open the repository's Actions tab.

**iOS:** `flutter.yml` also has an `ios` job on a macOS runner. Start it by hand (Actions → Flutter → Run workflow,
tick "ios"): it builds the app for the iOS Simulator, installs and launches it, and uploads a screenshot and the
simulator app. GitHub bills macOS minutes at 10x on private repositories. Real iPhones, .ipa files and TestFlight
need an Apple Developer account (not set up here).

Locally, with Flutter installed:

```bash
flutter create --platforms=android,web --project-name door_scan .   # once: platform folders
flutter run
flutter test
```
