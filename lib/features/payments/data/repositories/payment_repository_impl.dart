import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/features/payments/data/gateways/razorpay_gateway.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/domain/payment_gateway.dart';
import 'package:travluv/features/payments/domain/repositories/payment_repository.dart';
import 'package:travluv/features/payments/domain/usecases/pay_for_booking.dart';
import 'package:travluv/shared/models/money.dart';

part 'payment_repository_impl.freezed.dart';
part 'payment_repository_impl.g.dart';

@freezed
abstract class PaymentDto with _$PaymentDto {
  const factory PaymentDto({
    required String id,
    required String bookingId,
    required String status,
    required String provider,
    required String providerOrderId,
    required String publicKey,
    required Money amount,
  }) = _PaymentDto;
  const PaymentDto._();

  factory PaymentDto.fromJson(Map<String, dynamic> json) =>
      _$PaymentDtoFromJson(json);

  Payment toEntity() => Payment(
    id: id,
    bookingId: bookingId,
    status: enumFromApi(PaymentStatus.values, status, PaymentStatus.unknown),
    provider: provider,
    providerOrderId: providerOrderId,
    publicKey: publicKey,
    amount: amount,
  );
}

class PaymentRepositoryImpl implements PaymentRepository {
  const PaymentRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<Payment> start(
    String bookingId, {
    required String idempotencyKey,
  }) async {
    final dto = await _api.send(
      'POST',
      ApiEndpoints.bookingPayments(bookingId),
      PaymentDto.fromJson,
      idempotencyKey: idempotencyKey,
    );
    return dto.toEntity();
  }

  @override
  Future<Payment> confirm(String paymentId, Map<String, String> payload) async {
    final dto = await _api.send(
      'POST',
      ApiEndpoints.confirmPayment(paymentId),
      PaymentDto.fromJson,
      body: payload,
    );
    return dto.toEntity();
  }

  @override
  Future<Payment> byId(String paymentId) async {
    final dto = await _api.getObject(
      ApiEndpoints.payment(paymentId),
      PaymentDto.fromJson,
    );
    return dto.toEntity();
  }
}

@Riverpod(keepAlive: true)
PaymentRepository paymentRepository(Ref ref) =>
    PaymentRepositoryImpl(ref.watch(apiClientProvider));

@Riverpod(keepAlive: true)
List<PaymentGateway> paymentGateways(Ref ref) => const [RazorpayGateway()];

@Riverpod(keepAlive: true)
PayForBooking payForBooking(Ref ref) => PayForBooking(
  repository: ref.watch(paymentRepositoryProvider),
  gateways: ref.watch(paymentGatewaysProvider),
);
