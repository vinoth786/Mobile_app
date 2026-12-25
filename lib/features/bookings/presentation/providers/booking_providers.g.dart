// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BookingList)
final bookingListProvider = BookingListFamily._();

final class BookingListProvider
    extends $AsyncNotifierProvider<BookingList, PagedState<Booking>> {
  BookingListProvider._({
    required BookingListFamily super.from,
    required BookingScope super.argument,
  }) : super(
         retry: null,
         name: r'bookingListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingListHash();

  @override
  String toString() {
    return r'bookingListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BookingList create() => BookingList();

  @override
  bool operator ==(Object other) {
    return other is BookingListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingListHash() => r'bd7543a015662c3f560947f2dee4a41c42534909';

final class BookingListFamily extends $Family
    with
        $ClassFamilyOverride<
          BookingList,
          AsyncValue<PagedState<Booking>>,
          PagedState<Booking>,
          FutureOr<PagedState<Booking>>,
          BookingScope
        > {
  BookingListFamily._()
    : super(
        retry: null,
        name: r'bookingListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookingListProvider call(BookingScope scope) =>
      BookingListProvider._(argument: scope, from: this);

  @override
  String toString() => r'bookingListProvider';
}

abstract class _$BookingList extends $AsyncNotifier<PagedState<Booking>> {
  late final _$args = ref.$arg as BookingScope;
  BookingScope get scope => _$args;

  FutureOr<PagedState<Booking>> build(BookingScope scope);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PagedState<Booking>>, PagedState<Booking>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PagedState<Booking>>, PagedState<Booking>>,
              AsyncValue<PagedState<Booking>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(bookingDetails)
final bookingDetailsProvider = BookingDetailsFamily._();

final class BookingDetailsProvider
    extends $FunctionalProvider<AsyncValue<Booking>, Booking, FutureOr<Booking>>
    with $FutureModifier<Booking>, $FutureProvider<Booking> {
  BookingDetailsProvider._({
    required BookingDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'bookingDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookingDetailsHash();

  @override
  String toString() {
    return r'bookingDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Booking> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Booking> create(Ref ref) {
    final argument = this.argument as String;
    return bookingDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BookingDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookingDetailsHash() => r'369f679d1c2ad8bee4a02934c0cf0741255ba477';

final class BookingDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Booking>, String> {
  BookingDetailsFamily._()
    : super(
        retry: null,
        name: r'bookingDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BookingDetailsProvider call(String id) =>
      BookingDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'bookingDetailsProvider';
}
