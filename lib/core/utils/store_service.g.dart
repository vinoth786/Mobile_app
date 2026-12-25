// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(storeService)
final storeServiceProvider = StoreServiceProvider._();

final class StoreServiceProvider
    extends $FunctionalProvider<StoreService, StoreService, StoreService>
    with $Provider<StoreService> {
  StoreServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storeServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storeServiceHash();

  @$internal
  @override
  $ProviderElement<StoreService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StoreService create(Ref ref) {
    return storeService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoreService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoreService>(value),
    );
  }
}

String _$storeServiceHash() => r'9a8ebedd7dc6cf40ae60669a249a600f6b847c56';
