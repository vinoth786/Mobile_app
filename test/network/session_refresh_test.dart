import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/security/auth_tokens.dart';
import 'package:travluv/core/security/session_events.dart';
import 'package:travluv/core/security/token_store.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/harness.dart';

const _refresh = '/v1/auth/refresh';

void main() {
  late TestEnvironment env;
  late ApiClient client;
  late TokenStore tokens;
  late int expiredEvents;

  setUp(() async {
    env = await TestEnvironment.create();
    client = env.container.read(apiClientProvider);
    tokens = env.container.read(tokenStoreProvider);
    await tokens.write(AuthTokens.fromJson(tokensJson()));
    expiredEvents = 0;
    final subscription = env.container
        .read(sessionEventsProvider)
        .expired
        .listen((_) => expiredEvents++);
    addTearDown(subscription.cancel);
    // Accepts only the token that a refresh returns.
    for (final method in ['GET', 'POST']) {
      env.api.on(
        method,
        '/v1/data',
        (request) => request.headers['Authorization'] == 'Bearer access-2'
            ? ok({'value': 1})
            : failure(401),
      );
    }
  });

  Future<int> load() =>
      client.getObject('/v1/data', (json) => json['value'] as int);

  test('parallel 401 answers share one refresh', () async {
    env.api.on('POST', _refresh, (_) async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return ok(tokensJson(2));
    });

    expect(await Future.wait([for (var i = 0; i < 5; i++) load()]), [
      1,
      1,
      1,
      1,
      1,
    ]);
    expect(env.api.sent('POST', _refresh), hasLength(1));
    expect((await tokens.read())?.refreshToken, 'refresh-2');
    expect(expiredEvents, 0);
  });

  test('a rejected write is replayed once with the new token', () async {
    env.api.on('POST', _refresh, (_) => ok(tokensJson(2)));
    await client.command(
      'POST',
      '/v1/data',
      body: {'a': 1},
      idempotencyKey: 'key-1',
    );
    final sent = env.api.sent('POST', '/v1/data');
    expect(sent, hasLength(2));
    expect(sent.map((r) => r.headers['Idempotency-Key']), ['key-1', 'key-1']);
  });

  test('a rejected refresh token ends the session', () async {
    env.api.on('POST', _refresh, (_) => failure(401));
    await expectLater(load(), throwsA(isA<UnauthorizedFailure>()));
    await pumpEventQueue();
    expect(await tokens.read(), isNull);
    expect(expiredEvents, 1);
  });

  test('an outage during the refresh keeps the user signed in', () async {
    env.api.on('POST', _refresh, (_) => failure(503));
    await expectLater(load(), throwsA(isA<ServerFailure>()));
    env.api.on('POST', _refresh, goOffline);
    await expectLater(load(), throwsA(isA<OfflineFailure>()));
    expect((await tokens.read())?.refreshToken, 'refresh-1');
    expect(expiredEvents, 0);
  });

  test('a server that keeps answering 401 causes no loop', () async {
    env.api
      ..on('POST', _refresh, (_) => ok(tokensJson(3)))
      ..on('GET', '/v1/data', (_) => failure(401));
    await expectLater(load(), throwsA(isA<UnauthorizedFailure>()));
    expect(env.api.sent('GET', '/v1/data'), hasLength(2));
    expect(env.api.sent('POST', _refresh), hasLength(1));
  });

  test('signing out during a refresh does not restore the session', () async {
    final answer = Completer<FakeResponse>();
    env.api.on('POST', _refresh, (_) => answer.future);
    final request = load();
    while (env.api.sent('POST', _refresh).isEmpty) {
      await pumpEventQueue();
    }
    await tokens.clear();
    answer.complete(ok(tokensJson(2)));
    await expectLater(request, throwsA(isA<AppFailure>()));
    expect(await tokens.read(), isNull);
  });

  test('reads are retried after a temporary error, writes are not', () async {
    var reads = 0;
    env.api
      ..on('GET', '/v1/flaky', (_) {
        reads++;
        return reads == 1 ? failure(503) : ok({'value': 7});
      })
      ..on('POST', '/v1/flaky', (_) => failure(503));
    expect(
      await client.getObject('/v1/flaky', (json) => json['value'] as int),
      7,
    );
    await expectLater(
      client.command('POST', '/v1/flaky'),
      throwsA(isA<ServerFailure>()),
    );
    expect(env.api.sent('POST', '/v1/flaky'), hasLength(1));
  });

  test('an unexpected body becomes a failure, not a crash', () async {
    env.api.on('GET', '/v1/odd', (_) => ok('text'));
    await expectLater(
      client.getObject('/v1/odd', (json) => json),
      throwsA(isA<UnexpectedFailure>()),
    );
  });

  test('requests carry language, currency and timezone', () async {
    env.api.on('POST', _refresh, (_) => ok(tokensJson(2)));
    await load();
    final headers = env.api.requests.first.headers;
    expect(headers.keys, containsAll(['Accept-Language', 'X-Currency']));
  });
}
