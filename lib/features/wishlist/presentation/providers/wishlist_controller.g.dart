// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(wishlist)
final wishlistProvider = WishlistProvider._();

final class WishlistProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PropertySummary>>,
          List<PropertySummary>,
          FutureOr<List<PropertySummary>>
        >
    with
        $FutureModifier<List<PropertySummary>>,
        $FutureProvider<List<PropertySummary>> {
  WishlistProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wishlistProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wishlistHash();

  @$internal
  @override
  $FutureProviderElement<List<PropertySummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PropertySummary>> create(Ref ref) {
    return wishlist(ref);
  }
}

String _$wishlistHash() => r'41ddd1ed84c540f751b81568efab69f411ee76d0';

/// Ids of saved properties. Kept apart from the list, so that a tap on one
/// heart updates that heart only.

@ProviderFor(SavedPropertyIds)
final savedPropertyIdsProvider = SavedPropertyIdsProvider._();

/// Ids of saved properties. Kept apart from the list, so that a tap on one
/// heart updates that heart only.
final class SavedPropertyIdsProvider
    extends $NotifierProvider<SavedPropertyIds, Set<String>> {
  /// Ids of saved properties. Kept apart from the list, so that a tap on one
  /// heart updates that heart only.
  SavedPropertyIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedPropertyIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedPropertyIdsHash();

  @$internal
  @override
  SavedPropertyIds create() => SavedPropertyIds();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$savedPropertyIdsHash() => r'fc98e9b61289239d66e9392ff705cdf575bff0d0';

/// Ids of saved properties. Kept apart from the list, so that a tap on one
/// heart updates that heart only.

abstract class _$SavedPropertyIds extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
