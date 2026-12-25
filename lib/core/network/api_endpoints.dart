/// Every backend path in one place, relative to `API_BASE_URL`.
/// The contract is documented in `docs/API_CONTRACT.md`.
abstract final class ApiEndpoints {
  // Authentication
  static const login = '/v1/auth/login';
  static const register = '/v1/auth/register';
  static const refresh = '/v1/auth/refresh';
  static const logout = '/v1/auth/logout';
  static const me = '/v1/me';
  static const becomeHost = '/v1/me/host';
  static const devices = '/v1/me/devices';

  // Discovery
  static const categories = '/v1/categories';
  static const destinations = '/v1/destinations';
  static const properties = '/v1/properties';
  static const featuredProperties = '/v1/properties/featured';
  static const nearbyProperties = '/v1/properties/nearby';
  static const experiences = '/v1/experiences';
  static const food = '/v1/food';
  static String property(String id) => '/v1/properties/$id';
  static String propertyRooms(String id) => '/v1/properties/$id/rooms';
  static String propertyReviews(String id) => '/v1/properties/$id/reviews';
  static String propertyDirections(String id) =>
      '/v1/properties/$id/directions';
  static String hourlySlots(String id) => '/v1/properties/$id/hourly-slots';

  // Wishlist
  static const wishlist = '/v1/wishlist';
  static String wishlistItem(String id) => '/v1/wishlist/$id';

  // Bookings and payments
  static const quotes = '/v1/quotes';
  static const bookings = '/v1/bookings';
  static String booking(String id) => '/v1/bookings/$id';
  static String cancellationQuote(String id) =>
      '/v1/bookings/$id/cancellation-quote';
  static String cancelBooking(String id) => '/v1/bookings/$id/cancel';
  static String bookingRefund(String id) => '/v1/bookings/$id/refund';
  static String bookingReview(String id) => '/v1/bookings/$id/review';
  static String bookingPayments(String id) => '/v1/bookings/$id/payments';
  static String payment(String id) => '/v1/payments/$id';
  static String confirmPayment(String id) => '/v1/payments/$id/confirm';

  // Notifications and uploads
  static const notifications = '/v1/notifications';
  static String notificationRead(String id) => '/v1/notifications/$id/read';
  static const uploads = '/v1/uploads';

  // Host
  static const hostDashboard = '/v1/host/dashboard';
  static const hostProperties = '/v1/host/properties';
  static const hostBookings = '/v1/host/bookings';
  static const hostEarnings = '/v1/host/earnings';
  static const hostReviews = '/v1/host/reviews';
  static String hostProperty(String id) => '/v1/host/properties/$id';
  static String hostPropertyPhotos(String id) =>
      '/v1/host/properties/$id/photos';
  static String hostPropertyVideo(String id) => '/v1/host/properties/$id/video';
  static String hostRooms(String id) => '/v1/host/properties/$id/rooms';
  static String hostCalendar(String roomId) =>
      '/v1/host/rooms/$roomId/calendar';
  static String hostSlots(String roomId) =>
      '/v1/host/rooms/$roomId/hourly-slots';
  static String hostBookingDecision(String id) =>
      '/v1/host/bookings/$id/decision';
}
