# Architecture

Feature first, with clean-architecture layers inside each feature.

```
lib/
  main.dart, bootstrap.dart    start-up; only what the first frame needs
  app/                         router, theme, localization, configuration
  core/                        network, security, storage, media, push, logging
  shared/                      design-system components, models
  features/<name>/
    domain/                    entities, rules, repository interfaces (pure Dart)
    data/                      DTOs, repository implementations
    presentation/              providers, screens, widgets
test/  integration_test/  patrol_test/
```

Dependencies point inwards: presentation → domain ← data. A small feature has
fewer files: a read-only list needs no interface or use case. A use case exists
only where several steps must happen in order (`PayForBooking`).

## Decisions

**State: Riverpod with code generation.** Riverpod's own retry is switched off,
because Dio already retries. Form input stays in widgets.

**Navigation: GoRouter.** All rules are in one pure function,
`resolveRedirect`. Search filters and booking drafts live in the URL, so they
survive sign-in and process death. go_router re-checks only the bottom page of
the stack; `app_router.dart` and `sign_in_screen.dart` cover pushed pages.
External links pass the allow-list in `parseDeepLink`; checkout cannot be linked.

**Errors.** Repositories throw only `AppFailure`. The interface turns it into
translated text and never shows a server message.

**Network.** Interceptor order: context headers, auth, retry, logging.
- Only GET and HEAD are retried.
- Refresh is single flight, because refresh tokens rotate.
- An outage never signs the user out; only a rejected token does.

**Sessions.** Tokens are in the Keychain or Android Keystore, never in
preferences, the database or logs. Signing out clears personal data. On iOS a
fresh install clears the keychain. The optional biometric lock hides the session
at start.

**Bookings.** Availability in the app is a hint. The backend decides, and a 409
loads a new quote. One idempotency key per quote; an existing booking is reused.

**Payments.** The app shows "paid" only for a status read from the backend. If
the answer is unknown it says "processing", so nobody is invited to pay twice.
Card data is entered in the provider's own screen.

**Time and money.** Instants are UTC and shown in the zone of the property. Money
is an integer in the smallest unit.

**Storage.** Drift holds recent stays, searches and the last trips for offline
use. Preferences hold settings.

**Firebase** is optional at runtime. Without its files the app works without push
and reporting. FCM tokens are used although Firebase now prefers installation
IDs: that switch turns tokens off and needs a backend change.

## Packages that differ from the specification

| Requested | Used | Reason |
|---|---|---|
| `custom_lint` | not installed | Needs an older analyzer. `riverpod_lint` is now an analyzer plugin; its rules run in `dart analyze`, not `flutter analyze` |
| `golden_toolkit` | `matchesGoldenFile` | Discontinued |
| `video_thumbnail` | `fc_native_video_thumbnail` | Its build file uses `jcenter()`, which Gradle 9 removed |
| `retrofit`, `webview_flutter` | not installed | Their "only if needed" conditions are not met |
| `flutter/material.dart` | `material_ui` | Material moved to its own package |

## Tests

```sh
dart analyze
flutter test                                        # everything on this machine
flutter test --exclude-tags golden                  # not on macOS
flutter test test/goldens --update-goldens          # after a design change
flutter test integration_test --flavor development  # needs a device
patrol test --flavor development                    # needs a device, patrol_cli
```

`FakeApi` replaces the network below Dio, so tests run the real interceptors,
repositories, providers and router.
