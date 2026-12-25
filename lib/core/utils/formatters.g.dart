// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'formatters.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(formatters)
final formattersProvider = FormattersProvider._();

final class FormattersProvider
    extends $FunctionalProvider<Formatters, Formatters, Formatters>
    with $Provider<Formatters> {
  FormattersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'formattersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$formattersHash();

  @$internal
  @override
  $ProviderElement<Formatters> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Formatters create(Ref ref) {
    return formatters(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Formatters value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Formatters>(value),
    );
  }
}

String _$formattersHash() => r'f88350195f7469e42324c28be73b15608c93acb3';
