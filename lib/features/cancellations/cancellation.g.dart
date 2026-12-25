// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancellation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CancellationQuoteDto _$CancellationQuoteDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_CancellationQuoteDto', json, ($checkedConvert) {
  final val = _CancellationQuoteDto(
    refundAmount: $checkedConvert(
      'refund_amount',
      (v) => Money.fromJson(v as Map<String, dynamic>),
    ),
    fee: $checkedConvert(
      'fee',
      (v) => Money.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
}, fieldKeyMap: const {'refundAmount': 'refund_amount'});

Map<String, dynamic> _$CancellationQuoteDtoToJson(
  _CancellationQuoteDto instance,
) => <String, dynamic>{
  'refund_amount': instance.refundAmount.toJson(),
  'fee': instance.fee.toJson(),
};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CancellationController)
final cancellationControllerProvider = CancellationControllerFamily._();

final class CancellationControllerProvider
    extends $AsyncNotifierProvider<CancellationController, CancellationQuote> {
  CancellationControllerProvider._({
    required CancellationControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'cancellationControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cancellationControllerHash();

  @override
  String toString() {
    return r'cancellationControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CancellationController create() => CancellationController();

  @override
  bool operator ==(Object other) {
    return other is CancellationControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cancellationControllerHash() =>
    r'fd4181db257e87a953eee635a511442971978009';

final class CancellationControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CancellationController,
          AsyncValue<CancellationQuote>,
          CancellationQuote,
          FutureOr<CancellationQuote>,
          String
        > {
  CancellationControllerFamily._()
    : super(
        retry: null,
        name: r'cancellationControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CancellationControllerProvider call(String bookingId) =>
      CancellationControllerProvider._(argument: bookingId, from: this);

  @override
  String toString() => r'cancellationControllerProvider';
}

abstract class _$CancellationController
    extends $AsyncNotifier<CancellationQuote> {
  late final _$args = ref.$arg as String;
  String get bookingId => _$args;

  FutureOr<CancellationQuote> build(String bookingId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CancellationQuote>, CancellationQuote>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CancellationQuote>, CancellationQuote>,
              AsyncValue<CancellationQuote>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
