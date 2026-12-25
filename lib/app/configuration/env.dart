import 'package:envied/envied.dart';

part 'env.g.dart';

/// Build-time configuration, generated from the git-ignored `.env.*` files.
///
/// These values are compiled into the app and can be read by anyone who has
/// the binary. Never add a secret here; secrets belong on the backend.
abstract interface class Env {
  String get apiBaseUrl;
  String get webHost;
  String get logLevel;
  bool get firebaseEnabled;
  bool get analyticsEnabled;
  bool get mapsEnabled;
  bool get featureHourlyStays;
  bool get featureHostMode;
  bool get featureOnlinePayments;
}

@Envied(path: '.env.development')
final class DevelopmentEnv implements Env {
  const DevelopmentEnv();

  @override
  @EnviedField(varName: 'API_BASE_URL')
  final String apiBaseUrl = _DevelopmentEnv.apiBaseUrl;

  @override
  @EnviedField(varName: 'WEB_HOST')
  final String webHost = _DevelopmentEnv.webHost;

  @override
  @EnviedField(varName: 'LOG_LEVEL')
  final String logLevel = _DevelopmentEnv.logLevel;

  @override
  @EnviedField(varName: 'FIREBASE_ENABLED')
  final bool firebaseEnabled = _DevelopmentEnv.firebaseEnabled;

  @override
  @EnviedField(varName: 'ANALYTICS_ENABLED')
  final bool analyticsEnabled = _DevelopmentEnv.analyticsEnabled;

  @override
  @EnviedField(varName: 'MAPS_ENABLED')
  final bool mapsEnabled = _DevelopmentEnv.mapsEnabled;

  @override
  @EnviedField(varName: 'FEATURE_HOURLY_STAYS')
  final bool featureHourlyStays = _DevelopmentEnv.featureHourlyStays;

  @override
  @EnviedField(varName: 'FEATURE_HOST_MODE')
  final bool featureHostMode = _DevelopmentEnv.featureHostMode;

  @override
  @EnviedField(varName: 'FEATURE_ONLINE_PAYMENTS')
  final bool featureOnlinePayments = _DevelopmentEnv.featureOnlinePayments;
}

@Envied(path: '.env.staging')
final class StagingEnv implements Env {
  const StagingEnv();

  @override
  @EnviedField(varName: 'API_BASE_URL')
  final String apiBaseUrl = _StagingEnv.apiBaseUrl;

  @override
  @EnviedField(varName: 'WEB_HOST')
  final String webHost = _StagingEnv.webHost;

  @override
  @EnviedField(varName: 'LOG_LEVEL')
  final String logLevel = _StagingEnv.logLevel;

  @override
  @EnviedField(varName: 'FIREBASE_ENABLED')
  final bool firebaseEnabled = _StagingEnv.firebaseEnabled;

  @override
  @EnviedField(varName: 'ANALYTICS_ENABLED')
  final bool analyticsEnabled = _StagingEnv.analyticsEnabled;

  @override
  @EnviedField(varName: 'MAPS_ENABLED')
  final bool mapsEnabled = _StagingEnv.mapsEnabled;

  @override
  @EnviedField(varName: 'FEATURE_HOURLY_STAYS')
  final bool featureHourlyStays = _StagingEnv.featureHourlyStays;

  @override
  @EnviedField(varName: 'FEATURE_HOST_MODE')
  final bool featureHostMode = _StagingEnv.featureHostMode;

  @override
  @EnviedField(varName: 'FEATURE_ONLINE_PAYMENTS')
  final bool featureOnlinePayments = _StagingEnv.featureOnlinePayments;
}

@Envied(path: '.env.production')
final class ProductionEnv implements Env {
  const ProductionEnv();

  @override
  @EnviedField(varName: 'API_BASE_URL')
  final String apiBaseUrl = _ProductionEnv.apiBaseUrl;

  @override
  @EnviedField(varName: 'WEB_HOST')
  final String webHost = _ProductionEnv.webHost;

  @override
  @EnviedField(varName: 'LOG_LEVEL')
  final String logLevel = _ProductionEnv.logLevel;

  @override
  @EnviedField(varName: 'FIREBASE_ENABLED')
  final bool firebaseEnabled = _ProductionEnv.firebaseEnabled;

  @override
  @EnviedField(varName: 'ANALYTICS_ENABLED')
  final bool analyticsEnabled = _ProductionEnv.analyticsEnabled;

  @override
  @EnviedField(varName: 'MAPS_ENABLED')
  final bool mapsEnabled = _ProductionEnv.mapsEnabled;

  @override
  @EnviedField(varName: 'FEATURE_HOURLY_STAYS')
  final bool featureHourlyStays = _ProductionEnv.featureHourlyStays;

  @override
  @EnviedField(varName: 'FEATURE_HOST_MODE')
  final bool featureHostMode = _ProductionEnv.featureHostMode;

  @override
  @EnviedField(varName: 'FEATURE_ONLINE_PAYMENTS')
  final bool featureOnlinePayments = _ProductionEnv.featureOnlinePayments;
}
