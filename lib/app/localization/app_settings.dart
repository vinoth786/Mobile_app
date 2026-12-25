import 'dart:ui' show PlatformDispatcher;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart' show Locale, ThemeMode;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/client_context.dart';
import 'package:travluv/core/storage/preferences_store.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

abstract final class SupportedRegions {
  /// Native names, so people can find their language in any interface.
  static const languages = {
    'en': 'English',
    'ta': 'தமிழ்',
    'hi': 'हिन्दी',
    'kn': 'ಕನ್ನಡ',
    'ml': 'മലയാളം',
    'te': 'తెలుగు',
  };
  static const currencies = ['INR', 'USD', 'EUR', 'GBP', 'AED', 'SGD', 'JPY'];
  static const countries = ['IN', 'US', 'GB', 'AE', 'SG', 'DE', 'JP'];
  static const timezones = [
    'Asia/Kolkata',
    'Asia/Dubai',
    'Asia/Singapore',
    'Asia/Tokyo',
    'Europe/London',
    'Europe/Berlin',
    'America/New_York',
    'America/Los_Angeles',
  ];
}

/// Language, currency, country and timezone are separate on purpose: someone
/// can read Tamil, live in Germany and pay in dollars.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    /// `null` follows the device.
    String? languageCode,
    @Default('INR') String currency,
    @Default('IN') String country,
    @Default('Asia/Kolkata') String timezone,
    @Default(ThemeMode.system) ThemeMode themeMode,
  }) = _AppSettings;
  const AppSettings._();

  Locale? get locale => languageCode == null ? null : Locale(languageCode!);

  String get effectiveLanguage {
    final code =
        languageCode ?? PlatformDispatcher.instance.locale.languageCode;
    return SupportedRegions.languages.containsKey(code) ? code : 'en';
  }
}

@Riverpod(keepAlive: true)
class AppSettingsController extends _$AppSettingsController {
  PreferencesStore get _store => ref.read(preferencesStoreProvider);

  @override
  AppSettings build() {
    listenSelf((_, next) => _publish(next));
    const defaults = AppSettings();
    return AppSettings(
      languageCode: _store.getString(PreferenceKey.languageCode),
      currency: _store.getString(PreferenceKey.currency) ?? defaults.currency,
      country: _store.getString(PreferenceKey.country) ?? defaults.country,
      timezone: _store.getString(PreferenceKey.timezone) ?? defaults.timezone,
      themeMode:
          ThemeMode.values.asNameMap()[_store.getString(
            PreferenceKey.themeMode,
          )] ??
          defaults.themeMode,
    );
  }

  Future<void> setLanguage(String? code) {
    state = state.copyWith(languageCode: code);
    return _store.setString(PreferenceKey.languageCode, code);
  }

  Future<void> setCurrency(String currency) {
    state = state.copyWith(currency: currency);
    return _store.setString(PreferenceKey.currency, currency);
  }

  Future<void> setCountry(String country) {
    state = state.copyWith(country: country);
    return _store.setString(PreferenceKey.country, country);
  }

  Future<void> setTimezone(String timezone) {
    state = state.copyWith(timezone: timezone);
    return _store.setString(PreferenceKey.timezone, timezone);
  }

  Future<void> setThemeMode(ThemeMode mode) {
    state = state.copyWith(themeMode: mode);
    return _store.setString(PreferenceKey.themeMode, mode.name);
  }

  void _publish(AppSettings settings) {
    ref.read(clientContextProvider)
      ..languageTag = settings.effectiveLanguage
      ..currency = settings.currency
      ..country = settings.country
      ..timezone = settings.timezone;
  }
}
