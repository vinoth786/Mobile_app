// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Client for the token endpoint only. It has no auth interceptor, so a
/// rejected refresh can never trigger another refresh.

@ProviderFor(refreshDio)
final refreshDioProvider = RefreshDioProvider._();

/// Client for the token endpoint only. It has no auth interceptor, so a
/// rejected refresh can never trigger another refresh.

final class RefreshDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Client for the token endpoint only. It has no auth interceptor, so a
  /// rejected refresh can never trigger another refresh.
  RefreshDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'refreshDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$refreshDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return refreshDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$refreshDioHash() => r'b3151d75b5b9f7c7c7a836c2bec8b468fa4e3fab';

/// Client for pre-signed storage URLs. It sends no app headers: S3 rejects
/// unsigned headers, and our access token must not reach a third party.

@ProviderFor(storageDio)
final storageDioProvider = StorageDioProvider._();

/// Client for pre-signed storage URLs. It sends no app headers: S3 rejects
/// unsigned headers, and our access token must not reach a third party.

final class StorageDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Client for pre-signed storage URLs. It sends no app headers: S3 rejects
  /// unsigned headers, and our access token must not reach a third party.
  StorageDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storageDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storageDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return storageDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$storageDioHash() => r'cda1a487cab90bef4625ca933c8cb948b0b896ce';

/// The main API client.

@ProviderFor(dio)
final dioProvider = DioProvider._();

/// The main API client.

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// The main API client.
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'0cc0ec337e7d371d4953f2b3ea340fcd189ea49b';
