import 'package:travluv/features/payments/domain/entities/payment.dart';

/// One payment provider. To add one, implement this interface and register
/// it in `paymentGatewaysProvider`; the booking flow does not change.
abstract interface class PaymentGateway {
  /// Matches the `provider` field of the backend.
  String get id;

  /// Opens the provider's own checkout, which collects the card details.
  Future<GatewayResult> pay(Payment payment);
}
