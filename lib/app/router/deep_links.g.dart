// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deep_links.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sends universal links, app links and notification taps to the router. The
/// route guard still applies to them.

@ProviderFor(DeepLinkListener)
final deepLinkListenerProvider = DeepLinkListenerProvider._();

/// Sends universal links, app links and notification taps to the router. The
/// route guard still applies to them.
final class DeepLinkListenerProvider
    extends $NotifierProvider<DeepLinkListener, void> {
  /// Sends universal links, app links and notification taps to the router. The
  /// route guard still applies to them.
  DeepLinkListenerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deepLinkListenerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deepLinkListenerHash();

  @$internal
  @override
  DeepLinkListener create() => DeepLinkListener();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$deepLinkListenerHash() => r'fbbccf505621e443ff1425b3a6f2059899fe4e61';

/// Sends universal links, app links and notification taps to the router. The
/// route guard still applies to them.

abstract class _$DeepLinkListener extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
