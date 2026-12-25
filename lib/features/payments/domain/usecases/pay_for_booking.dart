import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/domain/payment_gateway.dart';
import 'package:travluv/features/payments/domain/repositories/payment_repository.dart';

/// Runs one payment attempt.
///
/// Only a status read from the backend can produce [PaymentOutcome.paid]. The
/// provider's client response can be forged, or lost when the app is killed;
/// webhooks reach the backend either way.
class PayForBooking {
  const PayForBooking({
    required this.repository,
    required this.gateways,
    this.pollDelays = const [
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 3),
      Duration(seconds: 5),
    ],
  });

  final PaymentRepository repository;
  final List<PaymentGateway> gateways;
  final List<Duration> pollDelays;

  Future<PaymentOutcome> call(
    String bookingId, {
    required String idempotencyKey,
  }) async {
    final payment = await repository.start(
      bookingId,
      idempotencyKey: idempotencyKey,
    );
    // An earlier attempt with this key may already have settled.
    if (payment.status.isFinal) return _outcome(payment.status);

    final gateway = gateways
        .where((gateway) => gateway.id == payment.provider)
        .firstOrNull;
    if (gateway == null) {
      throw AppFailure.unexpected('Unsupported provider ${payment.provider}');
    }

    switch (await gateway.pay(payment)) {
      case GatewaySubmitted(:final payload):
        return _verify(payment.id, payload);
      case GatewayCancelled():
        // With UPI a payment can succeed although the sheet was closed.
        return _statusOr(payment.id, PaymentOutcome.cancelled);
      case GatewayFailed():
        return _statusOr(payment.id, PaymentOutcome.failed);
    }
  }

  Future<PaymentOutcome> _verify(
    String paymentId,
    Map<String, String> payload,
  ) async {
    try {
      var status = (await repository.confirm(paymentId, payload)).status;
      for (final delay in pollDelays) {
        if (status.isFinal) return _outcome(status);
        await Future<void>.delayed(delay);
        status = (await repository.byId(paymentId)).status;
      }
      return _outcome(status);
    } on AppFailure {
      // Money may have moved. Say "processing" rather than "failed", because
      // "failed" invites the user to pay twice.
      return PaymentOutcome.processing;
    }
  }

  Future<PaymentOutcome> _statusOr(
    String paymentId,
    PaymentOutcome fallback,
  ) async {
    try {
      return switch ((await repository.byId(paymentId)).status) {
        PaymentStatus.succeeded => PaymentOutcome.paid,
        PaymentStatus.processing => PaymentOutcome.processing,
        _ => fallback,
      };
    } on AppFailure {
      return PaymentOutcome.processing;
    }
  }

  PaymentOutcome _outcome(PaymentStatus status) => switch (status) {
    PaymentStatus.succeeded => PaymentOutcome.paid,
    PaymentStatus.failed ||
    PaymentStatus.refunded ||
    PaymentStatus.partiallyRefunded => PaymentOutcome.failed,
    PaymentStatus.pending ||
    PaymentStatus.processing ||
    PaymentStatus.unknown => PaymentOutcome.processing,
  };
}
