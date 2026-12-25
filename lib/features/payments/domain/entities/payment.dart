import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/shared/models/money.dart';

part 'payment.freezed.dart';

/// Reported by the backend after it checked with the payment provider.
enum PaymentStatus {
  pending,
  processing,
  succeeded,
  failed,
  refunded,
  partiallyRefunded,
  unknown;

  bool get isFinal => switch (this) {
    succeeded || failed || refunded || partiallyRefunded => true,
    pending || processing || unknown => false,
  };
}

@freezed
abstract class Payment with _$Payment {
  const factory Payment({
    required String id,
    required String bookingId,
    required PaymentStatus status,

    /// Id of the gateway that has to handle this payment.
    required String provider,
    required String providerOrderId,

    /// Publishable key. Provider secrets never reach the app.
    required String publicKey,
    required Money amount,
  }) = _Payment;
}

/// What the provider's checkout told the app. A hint about what to ask the
/// backend next, never proof of payment.
@freezed
sealed class GatewayResult with _$GatewayResult {
  const factory GatewayResult.submitted(Map<String, String> payload) =
      GatewaySubmitted;
  const factory GatewayResult.cancelled() = GatewayCancelled;
  const factory GatewayResult.failed(String code) = GatewayFailed;
}

/// Outcome shown to the user.
enum PaymentOutcome { paid, processing, cancelled, failed }
