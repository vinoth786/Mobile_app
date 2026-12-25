import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/network/client_context.dart';
import 'package:travluv/core/network/interceptors/auth_interceptor.dart';
import 'package:travluv/core/network/interceptors/context_interceptor.dart';
import 'package:travluv/core/network/interceptors/logging_interceptor.dart';
import 'package:travluv/core/network/retry_policy.dart';
import 'package:travluv/core/network/token_refresher.dart';
import 'package:travluv/core/security/token_store.dart';

part 'dio_client.g.dart';

BaseOptions _options(AppConfig config) => BaseOptions(
  baseUrl: config.apiBaseUrl,
  connectTimeout: const Duration(seconds: 10),
  sendTimeout: const Duration(seconds: 30),
  receiveTimeout: const Duration(seconds: 20),
  contentType: Headers.jsonContentType,
);

/// Client for the token endpoint only. It has no auth interceptor, so a
/// rejected refresh can never trigger another refresh.
@Riverpod(keepAlive: true)
Dio refreshDio(Ref ref) {
  final dio = Dio(_options(ref.watch(appConfigProvider)));
  dio.interceptors.addAll([
    ContextInterceptor(ref.watch(clientContextProvider)),
    LoggingInterceptor(ref.watch(appLoggerProvider)),
  ]);
  ref.onDispose(dio.close);
  return dio;
}

/// Client for pre-signed storage URLs. It sends no app headers: S3 rejects
/// unsigned headers, and our access token must not reach a third party.
@Riverpod(keepAlive: true)
Dio storageDio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(minutes: 5),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );
  ref.onDispose(dio.close);
  return dio;
}

/// The main API client.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final logger = ref.watch(appLoggerProvider);
  final dio = Dio(_options(ref.watch(appConfigProvider)));
  dio.interceptors.addAll([
    ContextInterceptor(ref.watch(clientContextProvider)),
    AuthInterceptor(
      dio: dio,
      tokenStore: ref.watch(tokenStoreProvider),
      refresher: ref.watch(tokenRefresherProvider),
    ),
    RetryInterceptor(
      dio: dio,
      retries: 2,
      retryDelays: const [
        Duration(milliseconds: 500),
        Duration(milliseconds: 1500),
      ],
      retryEvaluator: (error, attempt) => shouldRetry(error),
    ),
    LoggingInterceptor(logger),
  ]);
  ref.onDispose(dio.close);
  return dio;
}
