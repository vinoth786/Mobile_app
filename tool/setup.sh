#!/bin/sh
# Prepares a fresh checkout. Safe to run again: existing files are kept.
set -eu
cd "$(dirname "$0")/.."

copy_if_missing() {
  if [ ! -f "$2" ]; then
    cp "$1" "$2"
    echo "created $2"
  fi
}
for environment in development staging production; do
  copy_if_missing ".env.${environment}.example" ".env.${environment}"
done
copy_if_missing android/secrets.properties.example android/secrets.properties
copy_if_missing ios/Flutter/Secrets.xcconfig.example ios/Flutter/Secrets.xcconfig

flutter pub get
flutter gen-l10n
dart run build_runner build
