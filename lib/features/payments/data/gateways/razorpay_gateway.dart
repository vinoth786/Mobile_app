import 'dart:async';

import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/domain/payment_gateway.dart';

class RazorpayGateway implements PaymentGateway {
  const RazorpayGateway();

  @override
  String get id => 'razorpay';

  @override
  Future<GatewayResult> pay(Payment payment) async {
    final razorpay = Razorpay();
    final result = Completer<GatewayResult>();
    void complete(GatewayResult value) {
      if (!result.isCompleted) result.complete(value);
    }

    razorpay
      ..on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse response) {
        complete(
          GatewayResult.submitted({
            'order_id': ?response.orderId,
            'payment_id': ?response.paymentId,
            'signature': ?response.signature,
          }),
        );
      })
      ..on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse response) {
        complete(
          response.code == Razorpay.PAYMENT_CANCELLED
              ? const GatewayResult.cancelled()
              : GatewayResult.failed('${response.code}'),
        );
      })
      // The wallet app reports to Razorpay; the backend learns by webhook.
      ..on(Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse response) {
        complete(const GatewayResult.submitted({}));
      });

    try {
      razorpay.open({
        'key': payment.publicKey,
        'order_id': payment.providerOrderId,
        'amount': payment.amount.minorUnits,
        'currency': payment.amount.currency,
        'name': 'TravLuv',
      });
      return await result.future;
    } finally {
      razorpay.clear();
    }
  }
}
