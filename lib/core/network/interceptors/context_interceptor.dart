import 'package:dio/dio.dart';
import 'package:travluv/core/constants/http_headers.dart';
import 'package:travluv/core/network/client_context.dart';
import 'package:uuid/uuid.dart';

/// Adds locale, client and correlation headers. A retried request keeps its
/// original correlation id, so all attempts can be found in backend logs.
class ContextInterceptor extends Interceptor {
  const ContextInterceptor(this._context);

  final ClientContext _context;
  static const _uuid = Uuid();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers
      ..putIfAbsent(HttpHeaderNames.requestId, _uuid.v4)
      ..[HttpHeaderNames.language] = _context.languageTag
      ..[HttpHeaderNames.currency] = _context.currency
      ..[HttpHeaderNames.country] = _context.country
      ..[HttpHeaderNames.timezone] = _context.timezone
      ..[HttpHeaderNames.clientVersion] = _context.appVersion
      ..[HttpHeaderNames.clientPlatform] = _context.platform;
    handler.next(options);
  }
}
