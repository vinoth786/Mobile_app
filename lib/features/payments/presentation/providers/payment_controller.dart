import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/analytics/analytics_service.dart';
import 'package:travluv/features/bookings/presentation/providers/booking_providers.dart';
import 'package:travluv/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:uuid/uuid.dart';

part 'payment_controller.g.dart';

/// Holds the idempotency key of the current attempt for one booking.
///
/// The key is reused until the backend reports a final failure. Retrying
/// after a timeout or a closed sheet therefore resumes the same payment.
@riverpod
class PaymentController extends _$PaymentController {
  @override
  String build(String bookingId) => const Uuid().v4();

  Future<PaymentOutcome> pay() async {
    // Keeps the key alive while the provider's screen covers the app.
    final link = ref.keepAlive();
    try {
      final outcome = await ref
          .read(payForBookingProvider)
          .call(bookingId, idempotencyKey: state);
      if (outcome == PaymentOutcome.failed) state = const Uuid().v4();
      ref.read(analyticsProvider).track(AnalyticsEvent.paymentFinished, {
        'outcome': outcome.name,
      });
      ref.invalidateBooking(bookingId);
      return outcome;
    } finally {
      link.close();
    }
  }
}
