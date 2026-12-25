import 'package:dio/dio.dart';
import 'package:travluv/core/constants/http_headers.dart';
import 'package:travluv/core/network/token_refresher.dart';
import 'package:travluv/core/security/token_store.dart';

/// Attaches the access token and replays a request once after a refresh.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this._dio,
    required this._tokenStore,
    required this._refresher,
  });

  static const _replayed = 'auth.replayed';
  static const _scheme = 'Bearer ';

  final Dio _dio;
  final TokenStore _tokenStore;
  final TokenRefresher _refresher;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final tokens = await _tokenStore.read();
      if (tokens != null) {
        options.headers[HttpHeaderNames.authorization] =
            '$_scheme${tokens.accessToken}';
      }
      handler.next(options);
    } on Object catch (error, stackTrace) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final sent = options.headers[HttpHeaderNames.authorization] as String?;
    if (err.response?.statusCode != 401 ||
        sent == null ||
        options.extra[_replayed] == true) {
      return handler.next(err);
    }

    try {
      // A 401 means the server did not process the request, so replaying a
      // write here is safe.
      await _refresher.refresh(rejectedToken: sent.substring(_scheme.length));
      options.extra[_replayed] = true;
      final data = options.data;
      if (data is FormData) options.data = data.clone();
      handler.resolve(await _dio.fetch<dynamic>(options));
    } on SessionExpiredException {
      handler.next(err);
    } on DioException catch (error) {
      handler.next(error);
    } on Object catch (error, stackTrace) {
      handler.next(err.copyWith(error: error, stackTrace: stackTrace));
    }
  }
}
