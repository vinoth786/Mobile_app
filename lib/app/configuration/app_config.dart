import 'package:flutter/services.dart' show appFlavor;
import 'package:logger/logger.dart' show Level;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/configuration/env.dart';

part 'app_config.g.dart';

enum AppEnvironment { development, staging, production }

/// Compile-time switches. Turning one off hides the entry points of the
/// feature; the backend still enforces its own rules.
class FeatureFlags {
  const FeatureFlags({
    this.hourlyStays = true,
    this.hostMode = true,
    this.onlinePayments = true,
  });

  final bool hourlyStays;
  final bool hostMode;
  final bool onlinePayments;
}

/// Non-secret runtime configuration. Everything here ships inside the binary
/// and can be extracted, so it must never hold a secret.
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.webHost,
    this.logLevel = Level.info,
    this.firebaseEnabled = false,
    this.analyticsEnabled = false,
    this.mapsEnabled = false,
    this.features = const FeatureFlags(),
  });

  /// Picks the environment from the build flavor (`--flavor`).
  factory AppConfig.current() => switch (appFlavor) {
    'production' => AppConfig._fromEnv(
      AppEnvironment.production,
      const ProductionEnv(),
    ),
    'staging' => AppConfig._fromEnv(AppEnvironment.staging, const StagingEnv()),
    _ => AppConfig._fromEnv(AppEnvironment.development, const DevelopmentEnv()),
  };

  factory AppConfig._fromEnv(AppEnvironment environment, Env env) {
    final baseUrl = Uri.parse(env.apiBaseUrl);
    if (environment != AppEnvironment.development &&
        baseUrl.scheme != 'https') {
      throw StateError('API_BASE_URL must use https outside development.');
    }
    return AppConfig(
      environment: environment,
      apiBaseUrl: env.apiBaseUrl,
      webHost: env.webHost,
      logLevel: Level.values.byName(env.logLevel),
      firebaseEnabled: env.firebaseEnabled,
      analyticsEnabled: env.analyticsEnabled,
      mapsEnabled: env.mapsEnabled,
      features: FeatureFlags(
        hourlyStays: env.featureHourlyStays,
        hostMode: env.featureHostMode,
        onlinePayments: env.featureOnlinePayments,
      ),
    );
  }

  final AppEnvironment environment;
  final String apiBaseUrl;

  /// Host that serves Universal Links and Android App Links.
  final String webHost;
  final Level logLevel;
  final bool firebaseEnabled;
  final bool analyticsEnabled;
  final bool mapsEnabled;
  final FeatureFlags features;
}

@Riverpod(keepAlive: true)
AppConfig appConfig(Ref ref) => AppConfig.current();
