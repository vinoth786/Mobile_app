// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_context.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(clientContext)
final clientContextProvider = ClientContextProvider._();

final class ClientContextProvider
    extends $FunctionalProvider<ClientContext, ClientContext, ClientContext>
    with $Provider<ClientContext> {
  ClientContextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clientContextProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clientContextHash();

  @$internal
  @override
  $ProviderElement<ClientContext> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ClientContext create(Ref ref) {
    return clientContext(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClientContext value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClientContext>(value),
    );
  }
}

String _$clientContextHash() => r'e88bfcff935ffa8ee6cf75fa9908339fdd52f86d';
