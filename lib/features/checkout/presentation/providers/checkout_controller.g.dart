// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(checkoutQuote)
final checkoutQuoteProvider = CheckoutQuoteFamily._();

final class CheckoutQuoteProvider
    extends $FunctionalProvider<AsyncValue<Quote>, Quote, FutureOr<Quote>>
    with $FutureModifier<Quote>, $FutureProvider<Quote> {
  CheckoutQuoteProvider._({
    required CheckoutQuoteFamily super.from,
    required BookingDraft super.argument,
  }) : super(
         retry: null,
         name: r'checkoutQuoteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$checkoutQuoteHash();

  @override
  String toString() {
    return r'checkoutQuoteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Quote> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Quote> create(Ref ref) {
    final argument = this.argument as BookingDraft;
    return checkoutQuote(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckoutQuoteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$checkoutQuoteHash() => r'c55b9fc873326f3f0535a61bd5121ea8774d37f0';

final class CheckoutQuoteFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Quote>, BookingDraft> {
  CheckoutQuoteFamily._()
    : super(
        retry: null,
        name: r'checkoutQuoteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CheckoutQuoteProvider call(BookingDraft draft) =>
      CheckoutQuoteProvider._(argument: draft, from: this);

  @override
  String toString() => r'checkoutQuoteProvider';
}

/// Creates the booking for a draft, at most once. The state is the booking
/// that already exists, so a second tap after a failed payment pays for it
/// instead of reserving another room.

@ProviderFor(CheckoutController)
final checkoutControllerProvider = CheckoutControllerFamily._();

/// Creates the booking for a draft, at most once. The state is the booking
/// that already exists, so a second tap after a failed payment pays for it
/// instead of reserving another room.
final class CheckoutControllerProvider
    extends $NotifierProvider<CheckoutController, Booking?> {
  /// Creates the booking for a draft, at most once. The state is the booking
  /// that already exists, so a second tap after a failed payment pays for it
  /// instead of reserving another room.
  CheckoutControllerProvider._({
    required CheckoutControllerFamily super.from,
    required BookingDraft super.argument,
  }) : super(
         retry: null,
         name: r'checkoutControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$checkoutControllerHash();

  @override
  String toString() {
    return r'checkoutControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CheckoutController create() => CheckoutController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Booking? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Booking?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CheckoutControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$checkoutControllerHash() =>
    r'4ce7a43aaee233a4f2fe7aad13677f95f5bd5b05';

/// Creates the booking for a draft, at most once. The state is the booking
/// that already exists, so a second tap after a failed payment pays for it
/// instead of reserving another room.

final class CheckoutControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CheckoutController,
          Booking?,
          Booking?,
          Booking?,
          BookingDraft
        > {
  CheckoutControllerFamily._()
    : super(
        retry: null,
        name: r'checkoutControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Creates the booking for a draft, at most once. The state is the booking
  /// that already exists, so a second tap after a failed payment pays for it
  /// instead of reserving another room.

  CheckoutControllerProvider call(BookingDraft draft) =>
      CheckoutControllerProvider._(argument: draft, from: this);

  @override
  String toString() => r'checkoutControllerProvider';
}

/// Creates the booking for a draft, at most once. The state is the booking
/// that already exists, so a second tap after a failed payment pays for it
/// instead of reserving another room.

abstract class _$CheckoutController extends $Notifier<Booking?> {
  late final _$args = ref.$arg as BookingDraft;
  BookingDraft get draft => _$args;

  Booking? build(BookingDraft draft);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Booking?, Booking?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Booking?, Booking?>,
              Booking?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
