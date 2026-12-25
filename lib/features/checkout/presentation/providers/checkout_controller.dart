import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/analytics/analytics_service.dart';
import 'package:travluv/features/bookings/data/repositories/booking_repository_impl.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/presentation/providers/booking_providers.dart';
import 'package:uuid/uuid.dart';

part 'checkout_controller.g.dart';

@riverpod
Future<Quote> checkoutQuote(Ref ref, BookingDraft draft) =>
    ref.watch(bookingRepositoryProvider).quote(draft);

/// Creates the booking for a draft, at most once. The state is the booking
/// that already exists, so a second tap after a failed payment pays for it
/// instead of reserving another room.
@riverpod
class CheckoutController extends _$CheckoutController {
  final _idempotencyKeys = <String, String>{};

  @override
  Booking? build(BookingDraft draft) => null;

  Future<Booking> reserve(Quote quote) async {
    final existing = state;
    if (existing != null) return existing;

    final link = ref.keepAlive();
    try {
      final booking = await ref
          .read(bookingRepositoryProvider)
          .create(
            draft,
            quoteId: quote.id,
            // One key per quote: the backend rejects a key that is reused
            // with a different request body.
            idempotencyKey: _idempotencyKeys.putIfAbsent(
              quote.id,
              const Uuid().v4,
            ),
          );
      state = booking;
      ref.read(analyticsProvider).track(AnalyticsEvent.bookingCreated, {
        'kind': draft.stay is HourlyStay ? 'hourly' : 'overnight',
      });
      ref.invalidateBooking(booking.id);
      return booking;
    } finally {
      link.close();
    }
  }
}
