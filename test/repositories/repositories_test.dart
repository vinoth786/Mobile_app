import 'package:flutter_test/flutter_test.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:travluv/features/authentication/domain/entities/app_user.dart';
import 'package:travluv/features/bookings/data/repositories/booking_repository_impl.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/domain/repositories/booking_repository.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/properties/data/repositories/property_repository_impl.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/shared/models/geo_point.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/harness.dart';

void main() {
  late TestEnvironment env;
  setUp(() async => env = await TestEnvironment.create());

  group('authentication', () {
    test('stores the session in secure storage only', () async {
      env.api.on('POST', '/v1/auth/login', (_) => ok(sessionJson()));
      final repository = env.container.read(authRepositoryProvider);
      final user = await repository.signIn(email: 'a@b.c', password: 'secret');
      expect(user.name, 'Asha');
      expect(env.storage.values.values.join(), contains('refresh-1'));
      expect((await repository.restore())?.id, 'user-1');
    });

    test('roles added later are ignored', () async {
      env.api.on(
        'POST',
        '/v1/auth/login',
        (_) => ok(sessionJson(roles: ['host', 'inspector'])),
      );
      final user = await env.container
          .read(authRepositoryProvider)
          .signIn(email: 'a@b.c', password: 'secret');
      expect(user.roles, {UserRole.host});
    });

    test('sign-out works offline and leaves nothing behind', () async {
      env.api
        ..on('POST', '/v1/auth/login', (_) => ok(sessionJson()))
        ..on('POST', '/v1/auth/logout', goOffline);
      final repository = env.container.read(authRepositoryProvider);
      await repository.signIn(email: 'a@b.c', password: 'secret');
      await repository.signOut();
      expect(env.storage.values, isEmpty);
    });
  });

  group('bookings', () {
    BookingRepository repository() =>
        env.container.read(bookingRepositoryProvider);

    test('decodes stays and tolerates unknown states', () async {
      env.api.on(
        'GET',
        '/v1/bookings/b1',
        (_) => ok(bookingJson(status: 'on_hold', paymentStatus: 'succeeded')),
      );
      final booking = await repository().byId('b1');
      expect(booking.status, BookingStatus.unknown);
      expect(booking.paymentStatus, PaymentStatus.succeeded);
      expect(
        booking.stay,
        isA<HourlyStay>().having(
          (stay) => stay.start,
          'start',
          DateTime.utc(2030, 3, 10, 8, 30),
        ),
      );
    });

    test('shows the last known trips while offline', () async {
      env.api.on('GET', '/v1/bookings', (_) => ok([bookingJson()]));
      await repository().list(BookingScope.upcoming);
      env.api.on('GET', '/v1/bookings', goOffline);
      final cached = await repository().list(BookingScope.upcoming);
      expect(cached.items.single.reference, 'TL-1001');
    });

    test('does not hide a server error behind old data', () async {
      env.api.on('GET', '/v1/bookings', (_) => ok([bookingJson()]));
      await repository().list(BookingScope.upcoming);
      env.api.on('GET', '/v1/bookings', (_) => failure(403));
      await expectLater(
        repository().list(BookingScope.upcoming),
        throwsA(isA<ForbiddenFailure>()),
      );
    });
  });

  group('properties', () {
    test('sends the filter and the cursor', () async {
      env.api.on(
        'GET',
        '/v1/properties',
        (_) => ok([propertyJson()], nextCursor: 'c2'),
      );
      final page = await env.container
          .read(propertyRepositoryProvider)
          .search(
            const StayFilter(kind: StayKind.hourly, hours: 4),
            cursor: 'c1',
          );
      final query = env.api.requests.single.uri.queryParameters;
      expect(query, containsPair('kind', 'hourly'));
      expect(query, containsPair('hours', '4'));
      expect(query, containsPair('cursor', 'c1'));
      expect(page.nextCursor, 'c2');
      expect(page.items.single.type, PropertyType.villa);
    });

    test('never sends the exact position for a nearby search', () async {
      env.api.on('GET', '/v1/properties/nearby', (_) => ok(<Object>[]));
      await env.container
          .read(propertyRepositoryProvider)
          .nearby(const GeoPoint(12.971598, 77.594566));
      expect(env.api.requests.single.uri.queryParameters, {
        'lat': '12.97',
        'lng': '77.59',
      });
    });

    test('remembers viewed properties', () async {
      final repository = env.container.read(propertyRepositoryProvider);
      for (final id in ['p1', 'p2']) {
        env.api.on(
          'GET',
          '/v1/properties/$id',
          (_) => ok(propertyDetailsJson(id)),
        );
        await repository.details(id);
      }
      final recent = await repository.watchRecentlyViewed().first;
      expect(recent.map((item) => item.id).toSet(), {'p1', 'p2'});
    });
  });
}
