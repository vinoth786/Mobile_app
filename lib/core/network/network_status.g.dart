// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_status.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the TravLuv API is reachable.
///
/// connectivity_plus reports interface changes cheaply, but a connected Wi-Fi
/// can still have no internet. Reachability is therefore probed, only when the
/// interface changes, and against our own API instead of third-party hosts.
///
/// This drives the offline banner only. Requests are never blocked by it,
/// because the answer can be stale.

@ProviderFor(isOnline)
final isOnlineProvider = IsOnlineProvider._();

/// Whether the TravLuv API is reachable.
///
/// connectivity_plus reports interface changes cheaply, but a connected Wi-Fi
/// can still have no internet. Reachability is therefore probed, only when the
/// interface changes, and against our own API instead of third-party hosts.
///
/// This drives the offline banner only. Requests are never blocked by it,
/// because the answer can be stale.

final class IsOnlineProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  /// Whether the TravLuv API is reachable.
  ///
  /// connectivity_plus reports interface changes cheaply, but a connected Wi-Fi
  /// can still have no internet. Reachability is therefore probed, only when the
  /// interface changes, and against our own API instead of third-party hosts.
  ///
  /// This drives the offline banner only. Requests are never blocked by it,
  /// because the answer can be stale.
  IsOnlineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isOnlineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isOnlineHash();

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    return isOnline(ref);
  }
}

String _$isOnlineHash() => r'5923e4b3cfd4725686ec5b10d341170c58ea9369';
