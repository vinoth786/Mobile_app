// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_initializer.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Overridden in `bootstrap` with the real result.

@ProviderFor(firebaseStatus)
final firebaseStatusProvider = FirebaseStatusProvider._();

/// Overridden in `bootstrap` with the real result.

final class FirebaseStatusProvider
    extends $FunctionalProvider<FirebaseStatus, FirebaseStatus, FirebaseStatus>
    with $Provider<FirebaseStatus> {
  /// Overridden in `bootstrap` with the real result.
  FirebaseStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firebaseStatusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firebaseStatusHash();

  @$internal
  @override
  $ProviderElement<FirebaseStatus> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FirebaseStatus create(Ref ref) {
    return firebaseStatus(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseStatus>(value),
    );
  }
}

String _$firebaseStatusHash() => r'c426cbf39e1b510067d85276cf8ddc5a5f4ad20e';
