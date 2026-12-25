// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the idempotency key of the current attempt for one booking.
///
/// The key is reused until the backend reports a final failure. Retrying
/// after a timeout or a closed sheet therefore resumes the same payment.

@ProviderFor(PaymentController)
final paymentControllerProvider = PaymentControllerFamily._();

/// Holds the idempotency key of the current attempt for one booking.
///
/// The key is reused until the backend reports a final failure. Retrying
/// after a timeout or a closed sheet therefore resumes the same payment.
final class PaymentControllerProvider
    extends $NotifierProvider<PaymentController, String> {
  /// Holds the idempotency key of the current attempt for one booking.
  ///
  /// The key is reused until the backend reports a final failure. Retrying
  /// after a timeout or a closed sheet therefore resumes the same payment.
  PaymentControllerProvider._({
    required PaymentControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'paymentControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$paymentControllerHash();

  @override
  String toString() {
    return r'paymentControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PaymentController create() => PaymentController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PaymentControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$paymentControllerHash() => r'22c05f9b3a91e0e86042f9d00b6f8e4bbc3457a0';

/// Holds the idempotency key of the current attempt for one booking.
///
/// The key is reused until the backend reports a final failure. Retrying
/// after a timeout or a closed sheet therefore resumes the same payment.

final class PaymentControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PaymentController,
          String,
          String,
          String,
          String
        > {
  PaymentControllerFamily._()
    : super(
        retry: null,
        name: r'paymentControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Holds the idempotency key of the current attempt for one booking.
  ///
  /// The key is reused until the backend reports a final failure. Retrying
  /// after a timeout or a closed sheet therefore resumes the same payment.

  PaymentControllerProvider call(String bookingId) =>
      PaymentControllerProvider._(argument: bookingId, from: this);

  @override
  String toString() => r'paymentControllerProvider';
}

/// Holds the idempotency key of the current attempt for one booking.
///
/// The key is reused until the backend reports a final failure. Retrying
/// after a timeout or a closed sheet therefore resumes the same payment.

abstract class _$PaymentController extends $Notifier<String> {
  late final _$args = ref.$arg as String;
  String get bookingId => _$args;

  String build(String bookingId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
