import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_performance/firebase_performance.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/core/logging/app_logger.dart';

part 'firebase_initializer.g.dart';

class FirebaseStatus {
  const FirebaseStatus({this.ready = false, this.analyticsReady = false});

  final bool ready;
  final bool analyticsReady;
}

/// Starts Firebase from the native per-flavor files. When they are missing
/// the app keeps working without push, analytics and crash reports.
Future<FirebaseStatus> initializeFirebase(
  AppConfig config,
  AppLogger logger,
) async {
  if (!config.firebaseEnabled) return const FirebaseStatus();
  try {
    await Firebase.initializeApp();
    final reportCrashes = config.environment != AppEnvironment.development;
    await Future.wait([
      FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
        reportCrashes,
      ),
      FirebasePerformance.instance.setPerformanceCollectionEnabled(
        reportCrashes,
      ),
      FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(
        config.analyticsEnabled,
      ),
    ]);
    return FirebaseStatus(ready: true, analyticsReady: config.analyticsEnabled);
  } on Object catch (error, stackTrace) {
    logger.error('firebase.init_failed', error: error, stackTrace: stackTrace);
    return const FirebaseStatus();
  }
}

/// Overridden in `bootstrap` with the real result.
@Riverpod(keepAlive: true)
FirebaseStatus firebaseStatus(Ref ref) => const FirebaseStatus();
