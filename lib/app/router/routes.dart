import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';

/// All locations of the app. Screens build links only through this class.
abstract final class AppRoutes {
  static const onboarding = '/onboarding';
  static const signIn = '/sign-in';
  static const register = '/register';
  static const unlock = '/unlock';

  static const home = '/home';
  static const search = '/search';
  static const wishlist = '/wishlist';
  static const trips = '/trips';
  static const account = '/account';

  static const stays = '/stays';
  static const destinations = '/destinations';
  static const experiences = '/experiences';
  static const food = '/food';
  static const nearby = '/nearby';
  static const properties = '/properties';
  static const checkout = '/checkout';
  static const notifications = '/notifications';
  static const settings = '/settings';

  static const host = '/host';
  static const hostBookings = '/host/bookings';
  static const hostProperties = '/host/properties';
  static const hostNewProperty = '/host/properties/new';
  static const hostEarnings = '/host/earnings';
  static const hostAccount = '/host/account';
  static const hostReviews = '/host/reviews';
  static const hostCamera = '/host/camera';

  static String signInFrom(String? from) => _withFrom(signIn, from);
  static String registerFrom(String? from) => _withFrom(register, from);

  static String staysFor(StayFilter filter) => _with(stays, filter.toQuery());
  static String property(String id, {StayFilter? filter}) => _with(
    '$properties/${Uri.encodeComponent(id)}',
    filter?.toQuery() ?? const {},
  );
  static String propertyReviews(String id) => '${property(id)}/reviews';
  static String checkoutFor(BookingDraft draft) =>
      _with(checkout, draft.toQuery());
  static String trip(String id) => '$trips/${Uri.encodeComponent(id)}';
  static String tripReview(String id) => '${trip(id)}/review';
  static String paymentResult(String id, PaymentOutcome outcome) =>
      _with('${trip(id)}/payment-result', {'outcome': outcome.name});

  static String hostProperty(String id) =>
      '$hostProperties/${Uri.encodeComponent(id)}';
  static String hostEditProperty(String id) => '${hostProperty(id)}/edit';
  static String hostCalendar(String roomId) =>
      '/host/rooms/${Uri.encodeComponent(roomId)}/calendar';
  static String hostSlots(String roomId) =>
      '/host/rooms/${Uri.encodeComponent(roomId)}/slots';

  static String _withFrom(String path, String? from) =>
      _with(path, {'from': ?from});

  static String _with(String path, Map<String, String> query) =>
      Uri(path: path, queryParameters: query.isEmpty ? null : query).toString();
}
