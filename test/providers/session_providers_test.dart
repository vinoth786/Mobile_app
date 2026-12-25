import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/security/biometric_service.dart';
import 'package:travluv/core/storage/preferences_store.dart';
import 'package:travluv/features/authentication/domain/entities/auth_state.dart';
import 'package:travluv/features/authentication/presentation/providers/app_mode_controller.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/features/bookings/data/repositories/booking_repository_impl.dart';
import 'package:travluv/features/bookings/domain/repositories/booking_repository.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/properties/presentation/providers/property_providers.dart';
import 'package:travluv/features/wishlist/presentation/providers/wishlist_controller.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/harness.dart';

class _MockBiometrics extends Mock implements BiometricService {}

void main() {
  late TestEnvironment env;
  late _MockBiometrics biometrics;

  AuthState state() => env.container.read(authControllerProvider);
  AuthController auth() => env.container.read(authControllerProvider.notifier);

  Future<void> signIn({List<String> roles = const ['traveller']}) {
    env.api.on('POST', '/v1/auth/login', (_) => ok(sessionJson(roles: roles)));
    return auth().signIn(email: 'a@b.c', password: 'secret');
  }

  setUp(() async {
    biometrics = _MockBiometrics();
    env = await TestEnvironment.create(
      overrides: [biometricServiceProvider.overrideWithValue(biometrics)],
    );
  });

  test('wrong credentials leave the user signed out', () async {
    env.api.on(
      'POST',
      '/v1/auth/login',
      (_) => failure(422, 'invalid_credentials'),
    );
    await expectLater(
      auth().signIn(email: 'a@b.c', password: 'wrong'),
      throwsA(const AppFailure.validation(code: 'invalid_credentials')),
    );
    expect(state(), const AuthState.guest());
  });

  test('an expired session signs out and removes personal data', () async {
    await signIn();
    env.api.on('GET', '/v1/bookings', (_) => ok([bookingJson()]));
    await env.container
        .read(bookingRepositoryProvider)
        .list(BookingScope.upcoming);

    env.api
      ..on('GET', '/v1/bookings', (_) => failure(401))
      ..on('POST', '/v1/auth/refresh', (_) => failure(401));
    await expectLater(
      env.container.read(bookingRepositoryProvider).list(BookingScope.upcoming),
      throwsA(isA<UnauthorizedFailure>()),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(state(), const AuthState.guest());
    expect(env.storage.values, isEmpty);
    expect(await env.database.readResponse('bookings.upcoming'), isNull);
  });

  test('the biometric lock hides the session until it is opened', () async {
    await signIn();
    final preferences = env.container.read(preferencesStoreProvider);
    await preferences.setBool(PreferenceKey.biometricLock, value: true);
    env.container.invalidate(authControllerProvider);
    env.api.on('GET', '/v1/me', (_) => ok(userJson()));

    await auth().restore();
    expect(state(), isA<LockedState>());
    expect(env.container.read(currentUserIdProvider), isNull);

    when(() => biometrics.authenticate(any())).thenAnswer((_) async => false);
    expect(await auth().unlock('reason'), isFalse);
    expect(state(), isA<LockedState>());

    when(() => biometrics.authenticate(any())).thenAnswer((_) async => true);
    expect(await auth().unlock('reason'), isTrue);
    expect(state(), isA<AuthenticatedState>());
    await pumpEventQueue();
  });

  test('a damaged session does not stop the app from starting', () async {
    env.storage.values.addAll({
      'session.tokens': '{broken',
      'session.user': '{broken',
    });
    await auth().restore();
    expect(state(), const AuthState.guest());
  });

  test('host mode ends when the user signs out', () async {
    await signIn(roles: ['traveller', 'host']);
    final mode = env.container.read(appModeControllerProvider.notifier);
    await mode.switchTo(AppMode.host);
    expect(env.container.read(appModeControllerProvider), AppMode.host);
    await auth().signOut();
    expect(env.container.read(appModeControllerProvider), AppMode.traveller);
  });

  group('wishlist', () {
    test('a refused change is rolled back', () async {
      await signIn();
      env.api
        ..on('GET', '/v1/wishlist', (_) => ok(<Object>[]))
        ..on('PUT', '/v1/wishlist/p1', (_) => failure(500));
      await env.container.read(wishlistProvider.future);
      final saved = env.container.read(savedPropertyIdsProvider.notifier);
      final change = saved.toggle('p1');
      expect(env.container.read(savedPropertyIdsProvider), {'p1'});
      await expectLater(change, throwsA(isA<ServerFailure>()));
      expect(env.container.read(savedPropertyIdsProvider), isEmpty);
    });
  });

  group('pagination', () {
    test('loads each page once and keeps items after an error', () async {
      env.api.on('GET', '/v1/properties', (request) {
        return switch (request.uri.queryParameters['cursor']) {
          null => ok([propertyJson()], nextCursor: 'c2'),
          'c2' => ok([propertyJson('p2')], nextCursor: 'c3'),
          _ => failure(500),
        };
      });
      final provider = propertySearchProvider(const StayFilter());
      env.container.listen(provider, (_, _) {});
      await env.container.read(provider.future);
      final notifier = env.container.read(provider.notifier);

      await Future.wait([notifier.loadMore(), notifier.loadMore()]);
      expect(env.api.requests, hasLength(2));

      await notifier.loadMore();
      final state = env.container.read(provider).requireValue;
      expect(state.items.map((item) => item.id), ['p1', 'p2']);
      expect(state.loadMoreError, isA<ServerFailure>());
      expect(state.isLoadingMore, isFalse);
    });
  });
}
