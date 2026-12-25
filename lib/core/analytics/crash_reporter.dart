import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/analytics/firebase_initializer.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/logging/app_logger.dart';

part 'crash_reporter.g.dart';

class CrashReporter {
  const CrashReporter({required this.logger, required this.remoteEnabled});

  final AppLogger logger;
  final bool remoteEnabled;

  void record(Object error, StackTrace? stackTrace, {bool fatal = false}) {
    // Failures with their own UI, such as being offline, are not defects.
    if (error is AppFailure &&
        error is! UnexpectedFailure &&
        error is! ServerFailure) {
      return;
    }
    logger.error('app.error', error: error, stackTrace: stackTrace);
    if (remoteEnabled) {
      FirebaseCrashlytics.instance
          .recordError(error, stackTrace, fatal: fatal)
          .ignore();
    }
  }
}

@Riverpod(keepAlive: true)
CrashReporter crashReporter(Ref ref) => CrashReporter(
  logger: ref.watch(appLoggerProvider),
  remoteEnabled: ref.watch(firebaseStatusProvider).ready,
);
