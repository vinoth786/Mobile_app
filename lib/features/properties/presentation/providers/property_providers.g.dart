// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PropertySearch)
final propertySearchProvider = PropertySearchFamily._();

final class PropertySearchProvider
    extends
        $AsyncNotifierProvider<PropertySearch, PagedState<PropertySummary>> {
  PropertySearchProvider._({
    required PropertySearchFamily super.from,
    required StayFilter super.argument,
  }) : super(
         retry: null,
         name: r'propertySearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertySearchHash();

  @override
  String toString() {
    return r'propertySearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PropertySearch create() => PropertySearch();

  @override
  bool operator ==(Object other) {
    return other is PropertySearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertySearchHash() => r'024d297a9db336ddf72a3c5f8640f40cb8c2a235';

final class PropertySearchFamily extends $Family
    with
        $ClassFamilyOverride<
          PropertySearch,
          AsyncValue<PagedState<PropertySummary>>,
          PagedState<PropertySummary>,
          FutureOr<PagedState<PropertySummary>>,
          StayFilter
        > {
  PropertySearchFamily._()
    : super(
        retry: null,
        name: r'propertySearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PropertySearchProvider call(StayFilter filter) =>
      PropertySearchProvider._(argument: filter, from: this);

  @override
  String toString() => r'propertySearchProvider';
}

abstract class _$PropertySearch
    extends $AsyncNotifier<PagedState<PropertySummary>> {
  late final _$args = ref.$arg as StayFilter;
  StayFilter get filter => _$args;

  FutureOr<PagedState<PropertySummary>> build(StayFilter filter);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PagedState<PropertySummary>>,
              PagedState<PropertySummary>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<PropertySummary>>,
                PagedState<PropertySummary>
              >,
              AsyncValue<PagedState<PropertySummary>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(featuredProperties)
final featuredPropertiesProvider = FeaturedPropertiesProvider._();

final class FeaturedPropertiesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PropertySummary>>,
          List<PropertySummary>,
          FutureOr<List<PropertySummary>>
        >
    with
        $FutureModifier<List<PropertySummary>>,
        $FutureProvider<List<PropertySummary>> {
  FeaturedPropertiesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featuredPropertiesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featuredPropertiesHash();

  @$internal
  @override
  $FutureProviderElement<List<PropertySummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PropertySummary>> create(Ref ref) {
    return featuredProperties(ref);
  }
}

String _$featuredPropertiesHash() =>
    r'c937ef8fca7f0f3402e108ff16a23b6e22c2f02b';

@ProviderFor(propertyDetails)
final propertyDetailsProvider = PropertyDetailsFamily._();

final class PropertyDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<PropertyDetails>,
          PropertyDetails,
          FutureOr<PropertyDetails>
        >
    with $FutureModifier<PropertyDetails>, $FutureProvider<PropertyDetails> {
  PropertyDetailsProvider._({
    required PropertyDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'propertyDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertyDetailsHash();

  @override
  String toString() {
    return r'propertyDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PropertyDetails> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PropertyDetails> create(Ref ref) {
    final argument = this.argument as String;
    return propertyDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PropertyDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertyDetailsHash() => r'06e14e8119598fe528408b080727aee198f83326';

final class PropertyDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PropertyDetails>, String> {
  PropertyDetailsFamily._()
    : super(
        retry: null,
        name: r'propertyDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PropertyDetailsProvider call(String id) =>
      PropertyDetailsProvider._(argument: id, from: this);

  @override
  String toString() => r'propertyDetailsProvider';
}

@ProviderFor(recentlyViewed)
final recentlyViewedProvider = RecentlyViewedProvider._();

final class RecentlyViewedProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PropertySummary>>,
          List<PropertySummary>,
          Stream<List<PropertySummary>>
        >
    with
        $FutureModifier<List<PropertySummary>>,
        $StreamProvider<List<PropertySummary>> {
  RecentlyViewedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentlyViewedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentlyViewedHash();

  @$internal
  @override
  $StreamProviderElement<List<PropertySummary>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PropertySummary>> create(Ref ref) {
    return recentlyViewed(ref);
  }
}

String _$recentlyViewedHash() => r'46de9d44f04c37ebc5fafbe40a651836500dcbe1';

/// Triggers the location prompt, so watch it only on the nearby screen.

@ProviderFor(nearbyStays)
final nearbyStaysProvider = NearbyStaysProvider._();

/// Triggers the location prompt, so watch it only on the nearby screen.

final class NearbyStaysProvider
    extends
        $FunctionalProvider<
          AsyncValue<NearbyStays>,
          NearbyStays,
          FutureOr<NearbyStays>
        >
    with $FutureModifier<NearbyStays>, $FutureProvider<NearbyStays> {
  /// Triggers the location prompt, so watch it only on the nearby screen.
  NearbyStaysProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nearbyStaysProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nearbyStaysHash();

  @$internal
  @override
  $FutureProviderElement<NearbyStays> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NearbyStays> create(Ref ref) {
    return nearbyStays(ref);
  }
}

String _$nearbyStaysHash() => r'1e489e796196a7c24abe2b02512415f5584625b3';

@ProviderFor(PropertyRoute)
final propertyRouteProvider = PropertyRouteFamily._();

final class PropertyRouteProvider
    extends $NotifierProvider<PropertyRoute, List<GeoPoint>> {
  PropertyRouteProvider._({
    required PropertyRouteFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'propertyRouteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertyRouteHash();

  @override
  String toString() {
    return r'propertyRouteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PropertyRoute create() => PropertyRoute();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<GeoPoint> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<GeoPoint>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PropertyRouteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertyRouteHash() => r'0854164f4bc3d327646c91600a67633ab67c837b';

final class PropertyRouteFamily extends $Family
    with
        $ClassFamilyOverride<
          PropertyRoute,
          List<GeoPoint>,
          List<GeoPoint>,
          List<GeoPoint>,
          String
        > {
  PropertyRouteFamily._()
    : super(
        retry: null,
        name: r'propertyRouteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PropertyRouteProvider call(String propertyId) =>
      PropertyRouteProvider._(argument: propertyId, from: this);

  @override
  String toString() => r'propertyRouteProvider';
}

abstract class _$PropertyRoute extends $Notifier<List<GeoPoint>> {
  late final _$args = ref.$arg as String;
  String get propertyId => _$args;

  List<GeoPoint> build(String propertyId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<GeoPoint>, List<GeoPoint>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<GeoPoint>, List<GeoPoint>>,
              List<GeoPoint>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
