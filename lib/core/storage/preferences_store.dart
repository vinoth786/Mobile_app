import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'preferences_store.g.dart';

/// Keys for non-sensitive settings. Credentials belong in `TokenStore`.
enum PreferenceKey {
  languageCode,
  currency,
  country,
  timezone,
  themeMode,
  onboardingDone,
  hostMode,
  biometricLock,
  installMarker,
  completedStays;

  String get storageKey => 'travluv.$name';
}

class PreferencesStore {
  const PreferencesStore(this._preferences);

  final SharedPreferencesWithCache _preferences;

  static Future<PreferencesStore> open() async => PreferencesStore(
    await SharedPreferencesWithCache.create(
      cacheOptions: SharedPreferencesWithCacheOptions(
        allowList: {for (final key in PreferenceKey.values) key.storageKey},
      ),
    ),
  );

  String? getString(PreferenceKey key) =>
      _preferences.getString(key.storageKey);

  bool getBool(PreferenceKey key) =>
      _preferences.getBool(key.storageKey) ?? false;

  int getInt(PreferenceKey key) => _preferences.getInt(key.storageKey) ?? 0;

  Future<void> setString(PreferenceKey key, String? value) => value == null
      ? _preferences.remove(key.storageKey)
      : _preferences.setString(key.storageKey, value);

  Future<void> setBool(PreferenceKey key, {required bool value}) =>
      _preferences.setBool(key.storageKey, value);

  Future<void> setInt(PreferenceKey key, int value) =>
      _preferences.setInt(key.storageKey, value);
}

/// Opened in `bootstrap` so that settings can be read synchronously.
@Riverpod(keepAlive: true)
PreferencesStore preferencesStore(Ref ref) =>
    throw StateError('preferencesStoreProvider must be overridden.');
