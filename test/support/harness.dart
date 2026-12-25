import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:travluv/app/app.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/deep_links.dart';
import 'package:travluv/app/theme/app_theme.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/network/dio_client.dart';
import 'package:travluv/core/network/network_status.dart';
import 'package:travluv/core/security/secure_storage.dart';
import 'package:travluv/core/storage/app_database.dart';
import 'package:travluv/core/storage/preferences_store.dart';

import 'fake_api.dart';

const testConfig = AppConfig(
  environment: AppEnvironment.development,
  apiBaseUrl: 'https://api.test',
  webHost: 'travluv.test',
  logLevel: Level.off,
);

class MemorySecureStorage implements SecureStorage {
  final values = <String, String>{};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;

  @override
  Future<void> delete(String key) async => values.remove(key);

  @override
  Future<void> deleteAll() async => values.clear();
}

/// App links come from the platform, which does not exist in tests.
class _NoDeepLinks extends DeepLinkListener {
  @override
  void build() {}
}

/// The real provider graph on top of a fake network, an in-memory database
/// and in-memory storage.
class TestEnvironment {
  TestEnvironment._(this.container, this.api, this.storage, this.database);

  static Future<TestEnvironment> create({
    List<Override> overrides = const [],
    MemorySecureStorage? storage,
  }) async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    final secureStorage = storage ?? MemorySecureStorage();
    final database = AppDatabase(NativeDatabase.memory());
    final api = FakeApi();
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        appConfigProvider.overrideWithValue(testConfig),
        appLoggerProvider.overrideWithValue(AppLogger(level: Level.off)),
        preferencesStoreProvider.overrideWithValue(
          await PreferencesStore.open(),
        ),
        secureStorageProvider.overrideWithValue(secureStorage),
        appDatabaseProvider.overrideWithValue(database),
        isOnlineProvider.overrideWith((ref) => Stream.value(true)),
        deepLinkListenerProvider.overrideWith(_NoDeepLinks.new),
        ...overrides,
      ],
    );
    container.read(dioProvider).httpClientAdapter = api;
    container.read(refreshDioProvider).httpClientAdapter = api;
    addTearDown(() async {
      container.dispose();
      await database.close();
    });
    return TestEnvironment._(container, api, secureStorage, database);
  }

  final ProviderContainer container;
  final FakeApi api;
  final MemorySecureStorage storage;
  final AppDatabase database;

  Widget get app => UncontrolledProviderScope(
    container: container,
    child: const TravLuvApp(),
  );

  /// One widget with the theme and localization of the app.
  Widget host(
    Widget child, {
    Locale locale = const Locale('en'),
    TextDirection? direction,
    ThemeData? theme,
  }) => UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme ?? AppTheme.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Builder(
        builder: (context) => Directionality(
          textDirection: direction ?? Directionality.of(context),
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
}
