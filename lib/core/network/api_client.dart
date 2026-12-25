import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/http_headers.dart';
import 'package:travluv/core/errors/failure_mapper.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/core/network/dio_client.dart';

part 'api_client.g.dart';

/// Typed facade over Dio. It is the only class data sources talk to, and it
/// guarantees that nothing but an `AppFailure` escapes.
class ApiClient {
  const ApiClient(this._dio);

  final Dio _dio;

  Future<T> getObject<T>(
    String path,
    T Function(Json json) decode, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) => _run(() async {
    final response = await _get(path, query, cancelToken);
    return ApiResponse.object(response.data, decode);
  });

  Future<List<T>> getList<T>(
    String path,
    T Function(Json json) decode, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) => _run(() async {
    final response = await _get(path, query, cancelToken);
    return ApiResponse.list(response.data, decode);
  });

  Future<Paged<T>> getPage<T>(
    String path,
    T Function(Json json) decode, {
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) => _run(() async {
    final response = await _get(path, query, cancelToken);
    return ApiResponse.page(response.data, decode);
  });

  /// Sends a write and decodes the returned object.
  ///
  /// Writes are never retried automatically. Pass [idempotencyKey] so that a
  /// retry started by the user cannot create a second booking or payment.
  Future<T> send<T>(
    String method,
    String path,
    T Function(Json json) decode, {
    Object? body,
    String? idempotencyKey,
    CancelToken? cancelToken,
  }) => _run(() async {
    final response = await _write(
      method,
      path,
      body,
      idempotencyKey,
      cancelToken,
    );
    return ApiResponse.object(response.data, decode);
  });

  /// Sends a write whose response body is not needed.
  Future<void> command(
    String method,
    String path, {
    Object? body,
    String? idempotencyKey,
    CancelToken? cancelToken,
  }) => _run(() => _write(method, path, body, idempotencyKey, cancelToken));

  Future<Response<dynamic>> _get(
    String path,
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  ) => _dio.get<dynamic>(
    path,
    queryParameters: query == null
        ? null
        : ({...query}..removeWhere((_, value) => value == null)),
    cancelToken: cancelToken,
  );

  Future<Response<dynamic>> _write(
    String method,
    String path,
    Object? body,
    String? idempotencyKey,
    CancelToken? cancelToken,
  ) => _dio.request<dynamic>(
    path,
    data: body,
    cancelToken: cancelToken,
    options: Options(
      method: method,
      headers: {HttpHeaderNames.idempotencyKey: ?idempotencyKey},
    ),
  );

  Future<T> _run<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on Object catch (error, stackTrace) {
      Error.throwWithStackTrace(mapToFailure(error), stackTrace);
    }
  }
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient(ref.watch(dioProvider));

extension RefCancellation on Ref {
  /// A token that is cancelled when the provider is disposed, which happens
  /// when the last screen that listens to it goes away.
  CancelToken cancelToken() {
    final token = CancelToken();
    onDispose(token.cancel);
    return token;
  }
}
