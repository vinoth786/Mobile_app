import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';

enum BookingScope { upcoming, past }

abstract interface class BookingRepository {
  Future<Quote> quote(BookingDraft draft);

  /// Repeating the call with the same [idempotencyKey] returns the same
  /// booking instead of creating another one.
  Future<Booking> create(
    BookingDraft draft, {
    required String quoteId,
    required String idempotencyKey,
  });

  /// The first page falls back to the last saved copy while offline.
  Future<Paged<Booking>> list(BookingScope scope, {String? cursor});

  Future<Booking> byId(String id);
}
