import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/core/logging/log_redactor.dart';

part 'app_logger.g.dart';

/// Structured logger. All fields pass through [redact], so a caller cannot
/// leak a token by logging a header map.
class AppLogger {
  AppLogger({required Level level, LogOutput? output})
    : _logger = Logger(
        level: level,
        filter: ProductionFilter(),
        printer: LogfmtPrinter(),
        output: output,
      );

  final Logger _logger;

  void debug(String event, [Map<String, Object?> fields = const {}]) =>
      _logger.d(_format(event, fields));

  void info(String event, [Map<String, Object?> fields = const {}]) =>
      _logger.i(_format(event, fields));

  void warning(String event, [Map<String, Object?> fields = const {}]) =>
      _logger.w(_format(event, fields));

  void error(
    String event, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  }) => _logger.e(
    _format(event, fields),
    error: error == null ? null : redactText('$error'),
    stackTrace: stackTrace,
  );

  Map<String, Object?> _format(String event, Map<String, Object?> fields) => {
    'event': event,
    ...redact(fields),
  };
}

@Riverpod(keepAlive: true)
AppLogger appLogger(Ref ref) =>
    AppLogger(level: ref.watch(appConfigProvider).logLevel);
