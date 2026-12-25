// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'host_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(hostDashboard)
final hostDashboardProvider = HostDashboardProvider._();

final class HostDashboardProvider
    extends
        $FunctionalProvider<
          AsyncValue<HostDashboard>,
          HostDashboard,
          FutureOr<HostDashboard>
        >
    with $FutureModifier<HostDashboard>, $FutureProvider<HostDashboard> {
  HostDashboardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hostDashboardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hostDashboardHash();

  @$internal
  @override
  $FutureProviderElement<HostDashboard> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HostDashboard> create(Ref ref) {
    return hostDashboard(ref);
  }
}

String _$hostDashboardHash() => r'09dd7d39b93d0602a469b2311dc795d7f3c8b802';

@ProviderFor(hostEarnings)
final hostEarningsProvider = HostEarningsProvider._();

final class HostEarningsProvider
    extends
        $FunctionalProvider<
          AsyncValue<HostEarnings>,
          HostEarnings,
          FutureOr<HostEarnings>
        >
    with $FutureModifier<HostEarnings>, $FutureProvider<HostEarnings> {
  HostEarningsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hostEarningsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hostEarningsHash();

  @$internal
  @override
  $FutureProviderElement<HostEarnings> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HostEarnings> create(Ref ref) {
    return hostEarnings(ref);
  }
}

String _$hostEarningsHash() => r'75f9f5b8380cc6b0ca9e66a1992e6c32f20e9ad4';

@ProviderFor(hostProperties)
final hostPropertiesProvider = HostPropertiesProvider._();

final class HostPropertiesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<HostProperty>>,
          List<HostProperty>,
          FutureOr<List<HostProperty>>
        >
    with
        $FutureModifier<List<HostProperty>>,
        $FutureProvider<List<HostProperty>> {
  HostPropertiesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hostPropertiesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hostPropertiesHash();

  @$internal
  @override
  $FutureProviderElement<List<HostProperty>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<HostProperty>> create(Ref ref) {
    return hostProperties(ref);
  }
}

String _$hostPropertiesHash() => r'8982e16aa1f98765d2f63ae0654e26918c4583eb';

@ProviderFor(hostRooms)
final hostRoomsProvider = HostRoomsFamily._();

final class HostRoomsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<HostRoom>>,
          List<HostRoom>,
          FutureOr<List<HostRoom>>
        >
    with $FutureModifier<List<HostRoom>>, $FutureProvider<List<HostRoom>> {
  HostRoomsProvider._({
    required HostRoomsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'hostRoomsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hostRoomsHash();

  @override
  String toString() {
    return r'hostRoomsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<HostRoom>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<HostRoom>> create(Ref ref) {
    final argument = this.argument as String;
    return hostRooms(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HostRoomsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hostRoomsHash() => r'3f88a148cb56781a40e5ded89f95d980a78f981f';

final class HostRoomsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<HostRoom>>, String> {
  HostRoomsFamily._()
    : super(
        retry: null,
        name: r'hostRoomsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HostRoomsProvider call(String propertyId) =>
      HostRoomsProvider._(argument: propertyId, from: this);

  @override
  String toString() => r'hostRoomsProvider';
}

@ProviderFor(hostSlots)
final hostSlotsProvider = HostSlotsFamily._();

final class HostSlotsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<HostSlot>>,
          List<HostSlot>,
          FutureOr<List<HostSlot>>
        >
    with $FutureModifier<List<HostSlot>>, $FutureProvider<List<HostSlot>> {
  HostSlotsProvider._({
    required HostSlotsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'hostSlotsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hostSlotsHash();

  @override
  String toString() {
    return r'hostSlotsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<HostSlot>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<HostSlot>> create(Ref ref) {
    final argument = this.argument as String;
    return hostSlots(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HostSlotsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hostSlotsHash() => r'6a6d863a98366d73ee7668b50900ee2a5bd1eca1';

final class HostSlotsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<HostSlot>>, String> {
  HostSlotsFamily._()
    : super(
        retry: null,
        name: r'hostSlotsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HostSlotsProvider call(String roomId) =>
      HostSlotsProvider._(argument: roomId, from: this);

  @override
  String toString() => r'hostSlotsProvider';
}

/// One month, keyed by its first day.

@ProviderFor(hostCalendar)
final hostCalendarProvider = HostCalendarFamily._();

/// One month, keyed by its first day.

final class HostCalendarProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CalendarDay>>,
          List<CalendarDay>,
          FutureOr<List<CalendarDay>>
        >
    with
        $FutureModifier<List<CalendarDay>>,
        $FutureProvider<List<CalendarDay>> {
  /// One month, keyed by its first day.
  HostCalendarProvider._({
    required HostCalendarFamily super.from,
    required (String, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'hostCalendarProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hostCalendarHash();

  @override
  String toString() {
    return r'hostCalendarProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<CalendarDay>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CalendarDay>> create(Ref ref) {
    final argument = this.argument as (String, DateTime);
    return hostCalendar(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is HostCalendarProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hostCalendarHash() => r'd7b225e5e89f47c6e669ca93c4973538c76f977c';

/// One month, keyed by its first day.

final class HostCalendarFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<CalendarDay>>,
          (String, DateTime)
        > {
  HostCalendarFamily._()
    : super(
        retry: null,
        name: r'hostCalendarProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One month, keyed by its first day.

  HostCalendarProvider call(String roomId, DateTime month) =>
      HostCalendarProvider._(argument: (roomId, month), from: this);

  @override
  String toString() => r'hostCalendarProvider';
}

@ProviderFor(HostBookings)
final hostBookingsProvider = HostBookingsFamily._();

final class HostBookingsProvider
    extends $AsyncNotifierProvider<HostBookings, PagedState<Booking>> {
  HostBookingsProvider._({
    required HostBookingsFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'hostBookingsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hostBookingsHash();

  @override
  String toString() {
    return r'hostBookingsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  HostBookings create() => HostBookings();

  @override
  bool operator ==(Object other) {
    return other is HostBookingsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hostBookingsHash() => r'3f670702fafcb7241ae7a0ef387046e77aa7bfb5';

final class HostBookingsFamily extends $Family
    with
        $ClassFamilyOverride<
          HostBookings,
          AsyncValue<PagedState<Booking>>,
          PagedState<Booking>,
          FutureOr<PagedState<Booking>>,
          bool
        > {
  HostBookingsFamily._()
    : super(
        retry: null,
        name: r'hostBookingsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HostBookingsProvider call({required bool pendingOnly}) =>
      HostBookingsProvider._(argument: pendingOnly, from: this);

  @override
  String toString() => r'hostBookingsProvider';
}

abstract class _$HostBookings extends $AsyncNotifier<PagedState<Booking>> {
  late final _$args = ref.$arg as bool;
  bool get pendingOnly => _$args;

  FutureOr<PagedState<Booking>> build({required bool pendingOnly});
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
    return element.handleCreate(ref, () => build(pendingOnly: _$args));
  }
}
