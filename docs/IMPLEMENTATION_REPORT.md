# Implementation report, 23 December 2026

## Verified by running it

| Check | Result |
|---|---|
| `flutter pub get`, `flutter gen-l10n`, `build_runner` | pass |
| `dart format` | applied |
| `flutter analyze`, `dart analyze` (with `riverpod_lint`) | no issues |
| `flutter test` | 88 pass: unit, network and auth, repository, provider, booking, payment, widget, accessibility, golden, 3 end-to-end journeys on a fake backend |
| Android debug APK, development and staging | built |
| Android release app bundle, production, minified, with lint | built, **unsigned** |
| Production package contents | only the production host, not debuggable, no advertising permissions |

## Not verified

- **iOS has never been built.** Xcode is not installed. Project files were only
  checked for structure and syntax.
- **The app has not run on a device or emulator.** `integration_test/` and
  `patrol_test/` pass analysis but were not executed. Camera, maps, biometrics,
  Razorpay, push and links are untested against the real platform, also in the
  minified build.
- **No backend existed.** `API_CONTRACT.md` is an assumption.
- **No profiling**, so there are no performance claims.
- Translations into Tamil, Hindi, Kannada, Malayalam and Telugu were machine
  drafted and need native review.

## Waiting for you

1. Confirm the web domains (`travluv.com` and its subdomains are assumed). The
   application ID `com.travluv.app` is confirmed.
2. Agree on the API contract with the backend team.
3. Firebase files, Maps keys, Razorpay account, Android signing key.
4. Xcode, an Apple team and an APNs key.
5. Link verification files on the web domains.

Steps are in `SETUP.md`.

## Known limitations

- Experiences and food can be browsed but not booked.
- Uploading an avatar, video or document shows a spinner, not a percentage.
- Tamil, Hindi and the other Indian scripts, and the rupee sign, use the system
  font: Urbanist has no glyphs for them.
- `flutter_image_compress_common`, `in_app_review`, `patrol` and
  `workmanager_android` apply an old Kotlin plugin that a future Flutter version
  will reject. Update them before upgrading Flutter.
- The logo and icon are placeholders drawn for this project.
