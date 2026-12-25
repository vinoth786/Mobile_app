import 'package:flutter_test/flutter_test.dart';
import 'package:travluv/app/router/deep_links.dart';
import 'package:travluv/app/router/route_guard.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/features/authentication/domain/entities/app_user.dart';
import 'package:travluv/features/authentication/domain/entities/auth_state.dart';
import 'package:travluv/features/authentication/presentation/providers/app_mode_controller.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';

const _user = AppUser(
  id: 'u',
  name: 'Asha',
  email: 'a@b.c',
  roles: {UserRole.host},
);

String? _redirect(
  String location, {
  AuthState auth = const AuthState.guest(),
  AppMode mode = AppMode.traveller,
  bool onboardingDone = true,
}) => resolveRedirect(
  uri: Uri.parse(location),
  auth: auth,
  mode: mode,
  onboardingDone: onboardingDone,
);

void main() {
  group('route guard', () {
    test('guests can browse, but need an account to book', () {
      expect(_redirect('/home'), isNull);
      expect(_redirect('/properties/p1'), isNull);
      final target = Uri.parse(_redirect('/checkout?room_id=r1')!);
      expect(target.path, AppRoutes.signIn);
      expect(target.queryParameters['from'], '/checkout?room_id=r1');
    });

    test('sign-in returns to the page that asked for it', () {
      expect(
        _redirect(
          AppRoutes.signInFrom('/trips/b1'),
          auth: const AuthState.authenticated(_user),
        ),
        '/trips/b1',
      );
    });

    test('a crafted return link cannot leave the app', () {
      for (final from in [
        'https://evil.test/x',
        '//evil.test/x',
        'javascript:alert(1)',
        '/sign-in',
      ]) {
        expect(safeReturnPath(from), isNull, reason: from);
      }
      expect(safeReturnPath('/trips'), '/trips');
    });

    test('a locked session shows nothing but the unlock page', () {
      const locked = AuthState.locked(_user);
      expect(_redirect('/trips', auth: locked), startsWith('/unlock'));
      expect(_redirect('/unlock', auth: locked), isNull);
      expect(
        _redirect(
          '/unlock?from=%2Ftrips',
          auth: const AuthState.authenticated(_user),
        ),
        '/trips',
      );
    });

    test('onboarding comes first and keeps the deep link', () {
      final target = Uri.parse(
        _redirect('/properties/p1', onboardingDone: false)!,
      );
      expect(target.path, AppRoutes.onboarding);
      expect(target.queryParameters['from'], '/properties/p1');
      expect(_redirect(target.toString()), '/properties/p1');
    });

    test('host pages need host mode', () {
      const auth = AuthState.authenticated(_user);
      expect(_redirect('/host/bookings', auth: auth), AppRoutes.account);
      expect(
        _redirect('/host/bookings', auth: auth, mode: AppMode.host),
        isNull,
      );
      expect(_redirect('/home', auth: auth, mode: AppMode.host), '/host');
      expect(_redirect('/host'), startsWith('/sign-in'));
      // "/hostel" must not count as "/host".
      expect(_redirect('/hostel'), isNull);
    });
  });

  group('deep links', () {
    String? parse(String? link) => parseDeepLink(link, webHost: 'travluv.com');

    test('accepts known pages from trusted sources', () {
      expect(parse('https://travluv.com/properties/p1'), '/properties/p1');
      expect(parse('travluv:///trips/b1'), '/trips/b1');
      expect(parse('/notifications'), '/notifications');
      expect(
        parse('https://travluv.com/stays?kind=hourly'),
        '/stays?kind=hourly',
      );
    });

    test('rejects everything else', () {
      for (final link in [
        null,
        '',
        'http://travluv.com/properties/p1',
        'https://evil.test/properties/p1',
        'https://travluv.com.evil.test/properties/p1',
        'travluv://evil/properties/p1',
        '//evil.test/properties/p1',
        'https://travluv.com/checkout?room_id=r1',
        'https://travluv.com/properties/../checkout',
        'https://travluv.com/settings',
        'javascript:alert(1)',
      ]) {
        expect(parse(link), isNull, reason: '$link');
      }
    });
  });

  group('state in the URL', () {
    test('a search survives a round trip', () {
      final filter = StayFilter(
        query: 'sea & sun',
        types: {PropertyType.villa, PropertyType.hotel},
        kind: StayKind.hourly,
        date: DateTime.utc(2030, 3, 10),
        hours: 5,
        guests: 3,
        rooms: 2,
      );
      final uri = Uri.parse(AppRoutes.staysFor(filter));
      expect(StayFilter.fromQuery(uri.queryParameters), filter);
    });

    test('nonsense in a search link falls back to defaults', () {
      final filter = StayFilter.fromQuery(const {
        'types': 'castle,villa',
        'kind': 'weekly',
        'hours': '99',
        'guests': '-4',
        'check_in': 'soon',
      });
      expect(filter, const StayFilter(types: {PropertyType.villa}, hours: 6));
    });

    test('a booking draft survives a round trip', () {
      final drafts = [
        BookingDraft(
          propertyId: 'p/1',
          roomId: 'r1',
          rooms: 2,
          stay: StayPeriod.hourly(
            slotId: 's1',
            start: DateTime.utc(2030, 3, 10, 8, 30),
            end: DateTime.utc(2030, 3, 10, 11, 30),
          ),
        ),
        BookingDraft(
          propertyId: 'p1',
          roomId: 'r1',
          guests: 4,
          stay: StayPeriod.overnight(
            checkIn: DateTime.utc(2030, 3, 10),
            checkOut: DateTime.utc(2030, 3, 12),
          ),
        ),
      ];
      for (final draft in drafts) {
        final uri = Uri.parse(AppRoutes.checkoutFor(draft));
        expect(BookingDraft.tryParse(uri.queryParameters), draft);
      }
    });

    test('a tampered draft is refused', () {
      const valid = {
        'property_id': 'p',
        'room_id': 'r',
        'guests': '1',
        'rooms': '1',
        'check_in': '2030-03-10',
        'check_out': '2030-03-11',
      };
      expect(BookingDraft.tryParse(valid), isNotNull);
      for (final change in [
        {'guests': '0'},
        {'rooms': 'x'},
        {'check_out': '2030-03-10'},
        {'check_in': 'bad'},
      ]) {
        expect(BookingDraft.tryParse({...valid, ...change}), isNull);
      }
    });
  });
}
