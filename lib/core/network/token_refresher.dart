import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/core/network/dio_client.dart';
import 'package:travluv/core/security/auth_tokens.dart';
import 'package:travluv/core/security/session_events.dart';
import 'package:travluv/core/security/token_store.dart';

part 'token_refresher.g.dart';

/// The refresh token was rejected; the user has to sign in again.
class SessionExpiredException implements Exception {
  const SessionExpiredException();
}

/// Exchanges the refresh token, with at most one request in flight.
///
/// The backend rotates refresh tokens and treats reuse of an old one as
/// theft. Two parallel refreshes would therefore sign the user out, so all
/// callers share a single future.
class TokenRefresher {
  TokenRefresher({
    required this._dio,
    required this._store,
    required this._events,
  });

  final Dio _dio;
  final TokenStore _store;
  final SessionEvents _events;
  Future<String>? _inFlight;

  /// Returns an access token newer than [rejectedToken].
  Future<String> refresh({required String rejectedToken}) =>
      _inFlight ??= _refresh(rejectedToken)
          .whenComplete(() => _inFlight = null);

  Future<String> _refresh(String rejectedToken) async {
    final current = await _store.read();
    if (current == null) throw const SessionExpiredException();
    // Another request already refreshed while this one was in flight.
    if (current.accessToken != rejectedToken) return current.accessToken;

    final AuthTokens fresh;
    try {
      final response = await _dio.post<dynamic>(
        ApiEndpoints.refresh,
        data: {'refresh_token': current.refreshToken},
      );
      fresh = ApiResponse.object(response.data, AuthTokens.fromJson);
    } on DioException catch (error) {
      // Only an explicit rejection ends the session. A timeout or a 503 must
      // not sign the user out.
      final status = error.response?.statusCode;
      if (status == 400 || status == 401 || status == 403) {
        await _expire(current);
        throw const SessionExpiredException();
      }
      rethrow;
    }

    // The user may have signed out while the request was running.
    if ((await _store.read())?.refreshToken != current.refreshToken) {
      throw const SessionExpiredException();
    }
    await _store.write(fresh);
    return fresh.accessToken;
  }

  Future<void> _expire(AuthTokens rejected) async {
    if ((await _store.read())?.refreshToken != rejected.refreshToken) return;
    await _store.clear();
    _events.notifyExpired();
  }
}

@Riverpod(keepAlive: true)
TokenRefresher tokenRefresher(Ref ref) => TokenRefresher(
  dio: ref.watch(refreshDioProvider),
  store: ref.watch(tokenStoreProvider),
  events: ref.watch(sessionEventsProvider),
);
