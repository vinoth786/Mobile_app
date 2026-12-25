# Mobile_app

TravLuv for iOS and Android: hotels, homestays, hourly stays, experiences and
food, with a host mode. One Flutter code base in six languages.

```sh
tool/setup.sh                               # once per checkout
flutter run --flavor development            # or staging, production
dart analyze && flutter test
flutter build apk --debug --flavor development
flutter build appbundle --release --flavor production   # needs a signing key
flutter build ipa --flavor production                   # needs Xcode
```

- [Setup](docs/SETUP.md): Firebase, Maps, signing, links, iOS
- [Architecture](docs/ARCHITECTURE.md): structure, decisions, tests
- [Implementation report](docs/IMPLEMENTATION_REPORT.md): what is verified and what is not
- [API contract](docs/API_CONTRACT.md): what the app expects from the backend
