import 'package:dio/dio.dart';

const _safeMethods = {'GET', 'HEAD'};
const _transientStatuses = {408, 429, 502, 503, 504};

/// Only reads are retried automatically.
///
/// A booking or payment request that timed out may have succeeded on the
/// server, so repeating it is always an explicit user action that reuses the
/// same idempotency key.
bool shouldRetry(DioException error) {
  if (!_safeMethods.contains(error.requestOptions.method.toUpperCase())) {
    return false;
  }
  return switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.connectionError => true,
    DioExceptionType.badResponse => _transientStatuses.contains(
      error.response?.statusCode,
    ),
    _ => false,
  };
}
