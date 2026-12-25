// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RefundDto _$RefundDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RefundDto', json, ($checkedConvert) {
      final val = _RefundDto(
        amount: $checkedConvert(
          'amount',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
        status: $checkedConvert('status', (v) => v as String),
        expectedBy: $checkedConvert(
          'expected_by',
          (v) => _$JsonConverterFromJson<String, DateTime>(
            v,
            const DateOnlyConverter().fromJson,
          ),
        ),
      );
      return val;
    }, fieldKeyMap: const {'expectedBy': 'expected_by'});

Map<String, dynamic> _$RefundDtoToJson(_RefundDto instance) =>
    <String, dynamic>{
      'amount': instance.amount.toJson(),
      'status': instance.status,
      'expected_by': _$JsonConverterToJson<String, DateTime>(
        instance.expectedBy,
        const DateOnlyConverter().toJson,
      ),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(bookingRefund)
final bookingRefundProvider = BookingRefundFamily._();

final class BookingRefundProvider
    extends $FunctionalProvider<AsyncValue<Refund>, Refund, FutureOr<Refund>>
    with $FutureModifier<Refund>, $FutureProvider<Refund> {
  BookingRefundProvider._({
    required BookingRefundFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'bookingRefundProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingRefundHash();

  @override
  String toString() {
    return r'bookingRefundProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Refund> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Refund> create(Ref ref) {
    final argument = this.argument as String;
    return bookingRefund(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BookingRefundProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingRefundHash() => r'0939e54531bcaf3441c6fa848787778692fba583';

final class BookingRefundFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Refund>, String> {
  BookingRefundFamily._()
    : super(
        retry: null,
        name: r'bookingRefundProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookingRefundProvider call(String bookingId) =>
      BookingRefundProvider._(argument: bookingId, from: this);

  @override
  String toString() => r'bookingRefundProvider';
}
