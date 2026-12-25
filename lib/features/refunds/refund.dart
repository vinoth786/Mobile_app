import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/shared/models/money.dart';

part 'refund.freezed.dart';
part 'refund.g.dart';

enum RefundStatus { pending, processing, completed, failed }

@freezed
abstract class Refund with _$Refund {
  const factory Refund({
    required Money amount,
    required RefundStatus status,
    DateTime? expectedBy,
  }) = _Refund;
}

@freezed
abstract class RefundDto with _$RefundDto {
  const factory RefundDto({
    required Money amount,
    required String status,
    @DateOnlyConverter() DateTime? expectedBy,
  }) = _RefundDto;
  const RefundDto._();

  factory RefundDto.fromJson(Map<String, dynamic> json) =>
      _$RefundDtoFromJson(json);

  Refund toEntity() => Refund(
    amount: amount,
    status: enumFromApi(RefundStatus.values, status, RefundStatus.processing),
    expectedBy: expectedBy,
  );
}

@riverpod
Future<Refund> bookingRefund(Ref ref, String bookingId) async {
  final dto = await ref
      .watch(apiClientProvider)
      .getObject(
        ApiEndpoints.bookingRefund(bookingId),
        RefundDto.fromJson,
        cancelToken: ref.cancelToken(),
      );
  return dto.toEntity();
}
