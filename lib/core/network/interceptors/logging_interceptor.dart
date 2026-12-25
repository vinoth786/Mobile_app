import 'package:dio/dio.dart';
import 'package:travluv/core/constants/http_headers.dart';
import 'package:travluv/core/logging/app_logger.dart';

/// Logs request metadata only. Bodies, headers and query strings are left out
/// on purpose: they can hold credentials and personal data.
class LoggingInterceptor extends Interceptor {
  const LoggingInterceptor(this._logger);

  static const _startedAt = 'log.startedAt';
  final AppLogger _logger;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startedAt] = DateTime.now();
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _logger.info(
      'http.response',
      _fields(response.requestOptions, response.statusCode),
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.type != DioExceptionType.cancel) {
      _logger.warning('http.error', {
        ..._fields(err.requestOptions, err.response?.statusCode),
        'type': err.type.name,
      });
    }
    handler.next(err);
  }

  Map<String, Object?> _fields(RequestOptions options, int? status) {
    final startedAt = options.extra[_startedAt];
    return {
      'method': options.method,
      'path': options.path,
      'status': status,
      'request_id': options.headers[HttpHeaderNames.requestId],
      if (startedAt is DateTime)
        'ms': DateTime.now().difference(startedAt).inMilliseconds,
    };
  }
}
