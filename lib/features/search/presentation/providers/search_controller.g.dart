// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recentSearches)
final recentSearchesProvider = RecentSearchesProvider._();

final class RecentSearchesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          Stream<List<String>>
        >
    with $FutureModifier<List<String>>, $StreamProvider<List<String>> {
  RecentSearchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentSearchesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentSearchesHash();

  @$internal
  @override
  $StreamProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<String>> create(Ref ref) {
    return recentSearches(ref);
  }
}

String _$recentSearchesHash() => r'1bca75fbf348e80e31847366fdc310d6eeccdd5e';

/// Criteria being edited on the search tab.

@ProviderFor(StaySearchController)
final staySearchControllerProvider = StaySearchControllerProvider._();

/// Criteria being edited on the search tab.
final class StaySearchControllerProvider
    extends $NotifierProvider<StaySearchController, StayFilter> {
  /// Criteria being edited on the search tab.
  StaySearchControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'staySearchControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$staySearchControllerHash();

  @$internal
  @override
  StaySearchController create() => StaySearchController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StayFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StayFilter>(value),
    );
  }
}

String _$staySearchControllerHash() =>
    r'291dbdf671e34ce1e72b32e443632b452d40f2e2';

/// Criteria being edited on the search tab.

abstract class _$StaySearchController extends $Notifier<StayFilter> {
  StayFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StayFilter, StayFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StayFilter, StayFilter>,
              StayFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
