import 'package:dio/dio.dart';
import 'package:travluv/core/constants/http_headers.dart';
import 'package:travluv/core/errors/app_failure.dart';

/// Normalizes transport and API errors into an [AppFailure].
///
/// Expected error body: `{"error": {"code": "...", "fields": {"name": "..."}}}`.
AppFailure mapToFailure(Object error) {
  if (error is AppFailure) return error;
  if (error is! DioException) return AppFailure.unexpected(error);

  switch (error.type) {
    case DioExceptionType.cancel:
      return const AppFailure.cancelled();
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const AppFailure.timeout();
    case DioExceptionType.connectionError:
      return const AppFailure.offline();
    // A certificate problem is never reported as "you are offline": it can
    // mean the connection is being intercepted.
    case DioExceptionType.badCertificate:
      return AppFailure.unexpected(error.type);
    default:
      final response = error.response;
      return response == null
          ? AppFailure.unexpected(error.error ?? error.type)
          : _fromResponse(response);
  }
}

AppFailure _fromResponse(Response<dynamic> response) {
  final body = response.data;
  final detail = body is Map && body['error'] is Map
      ? body['error'] as Map
      : const <dynamic, dynamic>{};
  final code = detail['code']?.toString();
  final rawFields = detail['fields'];
  final fields = <String, String>{
    if (rawFields is Map)
      for (final entry in rawFields.entries) '${entry.key}': '${entry.value}',
  };

  return switch (response.statusCode) {
    401 => const AppFailure.unauthorized(),
    403 => const AppFailure.forbidden(),
    404 || 410 => const AppFailure.notFound(),
    409 => AppFailure.conflict(code: code),
    400 || 422 => AppFailure.validation(code: code, fields: fields),
    413 => const AppFailure.fileTooLarge(maxBytes: 0),
    final status => AppFailure.server(
      status: status,
      requestId: response.requestOptions.headers[HttpHeaderNames.requestId]
          ?.toString(),
    ),
  };
}
