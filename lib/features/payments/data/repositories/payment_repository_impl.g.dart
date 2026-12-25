// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_repository_impl.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentDto _$PaymentDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PaymentDto',
  json,
  ($checkedConvert) {
    final val = _PaymentDto(
      id: $checkedConvert('id', (v) => v as String),
      bookingId: $checkedConvert('booking_id', (v) => v as String),
      status: $checkedConvert('status', (v) => v as String),
      provider: $checkedConvert('provider', (v) => v as String),
      providerOrderId: $checkedConvert('provider_order_id', (v) => v as String),
      publicKey: $checkedConvert('public_key', (v) => v as String),
      amount: $checkedConvert(
        'amount',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'bookingId': 'booking_id',
    'providerOrderId': 'provider_order_id',
    'publicKey': 'public_key',
  },
);

Map<String, dynamic> _$PaymentDtoToJson(_PaymentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'booking_id': instance.bookingId,
      'status': instance.status,
      'provider': instance.provider,
      'provider_order_id': instance.providerOrderId,
      'public_key': instance.publicKey,
      'amount': instance.amount.toJson(),
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(paymentRepository)
final paymentRepositoryProvider = PaymentRepositoryProvider._();

final class PaymentRepositoryProvider
    extends
        $FunctionalProvider<
          PaymentRepository,
          PaymentRepository,
          PaymentRepository
        >
    with $Provider<PaymentRepository> {
  PaymentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'paymentRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$paymentRepositoryHash();

  @$internal
  @override
  $ProviderElement<PaymentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PaymentRepository create(Ref ref) {
    return paymentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PaymentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PaymentRepository>(value),
    );
  }
}

String _$paymentRepositoryHash() => r'3c4e2cba1f9ea79689df377a2a2671280f41855e';

@ProviderFor(paymentGateways)
final paymentGatewaysProvider = PaymentGatewaysProvider._();

final class PaymentGatewaysProvider
    extends
        $FunctionalProvider<
          List<PaymentGateway>,
          List<PaymentGateway>,
          List<PaymentGateway>
        >
    with $Provider<List<PaymentGateway>> {
  PaymentGatewaysProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'paymentGatewaysProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$paymentGatewaysHash();

  @$internal
  @override
  $ProviderElement<List<PaymentGateway>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<PaymentGateway> create(Ref ref) {
    return paymentGateways(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<PaymentGateway> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<PaymentGateway>>(value),
    );
  }
}

String _$paymentGatewaysHash() => r'05488e81a276c4f756dbb13abcdde92c61d3266d';

@ProviderFor(payForBooking)
final payForBookingProvider = PayForBookingProvider._();

final class PayForBookingProvider
    extends $FunctionalProvider<PayForBooking, PayForBooking, PayForBooking>
    with $Provider<PayForBooking> {
  PayForBookingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'payForBookingProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$payForBookingHash();

  @$internal
  @override
  $ProviderElement<PayForBooking> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PayForBooking create(Ref ref) {
    return payForBooking(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PayForBooking value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PayForBooking>(value),
    );
  }
}

String _$payForBookingHash() => r'45b3f79bcc3f1839ec73e251e383166a3657a75f';
