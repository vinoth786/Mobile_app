import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

typedef FakeResponse = ({int status, Object? body});
typedef FakeHandler = FutureOr<FakeResponse> Function(RequestOptions request);

FakeResponse ok(Object? data, {String? nextCursor}) => (
  status: 200,
  body: {
    'data': data,
    'meta': {'next_cursor': nextCursor},
  },
);

FakeResponse failure(int status, [String code = 'error']) => (
  status: status,
  body: {
    'error': {'code': code},
  },
);

/// Replaces the network below Dio, so that the real interceptors, mappers and
/// repositories run in the tests.
class FakeApi implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  final _handlers = <String, FakeHandler>{};

  void on(String method, String path, FakeHandler handler) =>
      _handlers['$method $path'] = handler;

  List<RequestOptions> sent(String method, String path) => [
    for (final request in requests)
      if (request.method == method && request.uri.path == path) request,
  ];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    // Dio reuses the options object for a replay, so keep a snapshot.
    requests.add(options.copyWith(headers: {...options.headers}));
    final handler = _handlers['${options.method} ${options.uri.path}'];
    final response = handler == null
        ? failure(404, 'no_fake_for_${options.method}_${options.uri.path}')
        : await handler(options);
    return ResponseBody.fromString(
      jsonEncode(response.body),
      response.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Never goOffline(RequestOptions request) => throw DioException.connectionError(
  requestOptions: request,
  reason: 'offline',
);
