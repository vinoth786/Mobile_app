# Setup

## Every checkout

Needs Flutter 3.50.4 (Dart 3.14), JDK 21 and the Android SDK with platform 37.
JDK 17 is enough for debug builds, but the lint step of release builds crashes on
it (`List.removeLast()`). Select the JDK with `flutter config --jdk-dir <path>`.
iOS also needs a Mac with Xcode.

```sh
tool/setup.sh
flutter run --flavor development
```

`--flavor` selects everything: application ID, app name, `.env` file, Firebase
file and Maps key. Without it the development environment is used.

| Flavor | Application / bundle ID | `.env` file |
|---|---|---|
| development | `com.travluv.app.dev` | `.env.development` |
| staging | `com.travluv.app.staging` | `.env.staging` |
| production | `com.travluv.app` | `.env.production` |

`com.travluv.app` is the confirmed application ID. It can never change after the
first store release. It appears in `android/app/build.gradle.kts`, the Kotlin and Java package folders,
`ios/Flutter/*.xcconfig`, `background_tasks.dart` and the `patrol:` section of
`pubspec.yaml`.

`.env.*` values are compiled into the app and readable by anyone. They hold
addresses and switches, never secrets. Run `dart run build_runner build` after
changing one. The Android emulator reaches your computer at `10.0.2.2`; the iOS
simulator uses `localhost`.

## Firebase

Push, Crashlytics, Analytics and Performance are off until this is done.

1. Create one Firebase project per environment, and in each an Android and an iOS
   app with the IDs above.
2. Save `google-services.json` as `android/app/src/<flavor>/google-services.json`.
   Add all three together: the Gradle plugin is applied as soon as one exists and
   then needs the file of each flavor you build.
3. Save `GoogleService-Info.plist` as `ios/config/<flavor>/GoogleService-Info.plist`.
4. Set `FIREBASE_ENABLED=true` (and `ANALYTICS_ENABLED=true` if wanted, with the
   consent your markets require) and run code generation.
5. Upload an APNs key in Firebase, project settings, Cloud Messaging.
6. For readable iOS crash reports add the Crashlytics dSYM upload build phase in
   Xcode.

The files are git-ignored. Restrict their API keys in Google Cloud.

## Google Maps

1. Enable *Maps SDK for Android* and *Maps SDK for iOS*. Create one key per
   platform and flavor, restricted to package name plus certificate, or bundle ID.
2. Android: `android/secrets.properties`, or environment variables of the same
   name on CI.
3. iOS: `ios/Flutter/Secrets.xcconfig`.
4. Set `MAPS_ENABLED=true` and run code generation.

The Directions API is called by the backend. Its key must not be in the app.

## Android signing

```sh
keytool -genkeypair -v -keystore android/upload.jks -alias upload \
  -keyalg RSA -keysize 2048 -validity 10000
```

Copy `android/key.properties.example` to `android/key.properties` and fill it in.
Keep the keystore and passwords in a password manager. Without this file release
builds are unsigned and cannot be installed.

## Links

Serve these on every `WEB_HOST`, over HTTPS, without a redirect, as JSON:

- `/.well-known/assetlinks.json` with the application ID and the SHA-256 of the
  signing certificate (with Play App Signing, the one shown in the Play Console).
- `/.well-known/apple-app-site-association` with `<TEAM_ID>.<bundle id>` and the
  paths `/properties/*`, `/stays`, `/destinations`, `/experiences`, `/food`,
  `/trips/*`.

`WEB_HOST` is also in `ios/Flutter/<flavor>.xcconfig`; keep both equal.

## Razorpay

The backend creates orders and sends the publishable key; nothing is configured
in the app. The backend needs the secret and a webhook. To add a provider,
implement `PaymentGateway` and add it to `paymentGatewaysProvider`.

## iOS, first time

The project was configured without Xcode and has **never been built**.

1. Install Xcode, then:
   ```sh
   sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```
2. Open `ios/Runner.xcworkspace`, choose your team for the Runner target.
3. Check that *Push Notifications*, *Associated Domains* and *Background Modes*
   show no errors under Signing & Capabilities.
4. ```sh
   flutter build ios --flavor development --debug --no-codesign
   flutter build ipa --flavor production
   ```
5. Review `ios/Runner/PrivacyInfo.xcprivacy` against what the app really collects.
6. Patrol on iOS needs an extra UI test target, see <https://patrol.leancode.co>.
