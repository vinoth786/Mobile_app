import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/features/bookings/presentation/providers/booking_providers.dart';
import 'package:travluv/features/refunds/refund.dart';
import 'package:travluv/shared/models/money.dart';
import 'package:uuid/uuid.dart';

part 'cancellation.freezed.dart';
part 'cancellation.g.dart';

/// What the user gets back when cancelling now.
@freezed
abstract class CancellationQuote with _$CancellationQuote {
  const factory CancellationQuote({
    required Money refundAmount,
    required Money fee,
  }) = _CancellationQuote;
}

@freezed
abstract class CancellationQuoteDto with _$CancellationQuoteDto {
  const factory CancellationQuoteDto({
    required Money refundAmount,
    required Money fee,
  }) = _CancellationQuoteDto;
  const CancellationQuoteDto._();

  factory CancellationQuoteDto.fromJson(Map<String, dynamic> json) =>
      _$CancellationQuoteDtoFromJson(json);

  CancellationQuote toEntity() =>
      CancellationQuote(refundAmount: refundAmount, fee: fee);
}

@riverpod
class CancellationController extends _$CancellationController {
  final _idempotencyKey = const Uuid().v4();

  @override
  Future<CancellationQuote> build(String bookingId) async {
    final dto = await ref
        .watch(apiClientProvider)
        .getObject(
          ApiEndpoints.cancellationQuote(bookingId),
          CancellationQuoteDto.fromJson,
          cancelToken: ref.cancelToken(),
        );
    return dto.toEntity();
  }

  /// Sends the refund the user agreed to, so that the backend can reject the
  /// request when the amount changed in the meantime.
  Future<void> confirm(CancellationQuote accepted) async {
    final link = ref.keepAlive();
    try {
      await ref
          .read(apiClientProvider)
          .command(
            'POST',
            ApiEndpoints.cancelBooking(bookingId),
            body: {'accepted_refund': accepted.refundAmount.toJson()},
            idempotencyKey: _idempotencyKey,
          );
      ref
        ..invalidateBooking(bookingId)
        ..invalidate(bookingRefundProvider(bookingId));
    } finally {
      link.close();
    }
  }
}
