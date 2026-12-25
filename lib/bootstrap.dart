import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/app.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/core/analytics/crash_reporter.dart';
import 'package:travluv/core/analytics/firebase_initializer.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/network/client_context.dart';
import 'package:travluv/core/notifications/push_service.dart';
import 'package:travluv/core/security/secure_storage.dart';
import 'package:travluv/core/storage/app_database.dart';
import 'package:travluv/core/storage/preferences_store.dart';
import 'package:travluv/core/utils/background_tasks.dart';
import 'package:travluv/core/utils/device_info.dart';
import 'package:travluv/core/utils/store_service.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';

/// Prepares only what the first frame needs. The rest starts afterwards.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  final config = AppConfig.current();
  final logger = AppLogger(level: config.logLevel);

  final (preferences, firebase) = await (
    PreferencesStore.open(),
    initializeFirebase(config, logger),
  ).wait;
  if (firebase.ready) {
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  }

  final container = ProviderContainer(
    // Riverpod would retry failed providers by itself. Dio already retries
    // safe requests, and doing both multiplies the load on a failing backend.
    retry: (_, _) => null,
    overrides: [
      appConfigProvider.overrideWithValue(config),
      appLoggerProvider.overrideWithValue(logger),
      preferencesStoreProvider.overrideWithValue(preferences),
      firebaseStatusProvider.overrideWithValue(firebase),
    ],
  );
  _reportUncaughtErrors(container.read(crashReporterProvider));

  await _clearKeychainOnFreshInstall(container, preferences);
  await container.read(authControllerProvider.notifier).restore();

  runApp(
    UncontrolledProviderScope(container: container, child: const TravLuvApp()),
  );
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => unawaited(_startDeferredServices(container, logger)),
  );
}

void _reportUncaughtErrors(CrashReporter reporter) {
  FlutterError.onError = (details) {
    if (kDebugMode) FlutterError.presentError(details);
    reporter.record(details.exception, details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    reporter.record(error, stackTrace, fatal: true);
    return true;
  };
}

/// The iOS keychain survives deleting the app. Without this, a reinstall
/// would silently sign in the previous user.
Future<void> _clearKeychainOnFreshInstall(
  ProviderContainer container,
  PreferencesStore preferences,
) async {
  if (preferences.getBool(PreferenceKey.installMarker)) return;
  await container.read(secureStorageProvider).deleteAll();
  await preferences.setBool(PreferenceKey.installMarker, value: true);
}

Future<void> _startDeferredServices(
  ProviderContainer container,
  AppLogger logger,
) async {
  Future<void> guarded(String name, Future<void> Function() start) async {
    try {
      await start();
    } on Object catch (error, stackTrace) {
      logger.error('startup.$name', error: error, stackTrace: stackTrace);
    }
  }

  await guarded('package_info', () async {
    final info = await container.read(packageInfoProvider.future);
    container.read(clientContextProvider).appVersion = info.version;
  });
  await guarded('push', () => container.read(pushServiceProvider).start());
  await guarded('cleanup', () async {
    // iOS purges the temporary directory itself and gives no guarantee about
    // background time, so there the cache is trimmed while the app is open.
    if (Platform.isAndroid) return scheduleCleanup();
    await trimCache(container.read(appDatabaseProvider));
  });
  await guarded(
    'update_check',
    () => container.read(storeServiceProvider).checkForUpdate(),
  );
}
