import 'package:travluv/features/payments/domain/entities/payment.dart';

abstract interface class PaymentRepository {
  Future<Payment> start(String bookingId, {required String idempotencyKey});

  /// Hands the provider response to the backend, which checks the signature.
  Future<Payment> confirm(String paymentId, Map<String, String> payload);

  Future<Payment> byId(String paymentId);
}
