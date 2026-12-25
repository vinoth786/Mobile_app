// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destination_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DestinationDto _$DestinationDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DestinationDto', json, ($checkedConvert) {
      final val = _DestinationDto(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        country: $checkedConvert('country', (v) => v as String),
        imageUrl: $checkedConvert('image_url', (v) => v as String?),
        stayCount: $checkedConvert('stay_count', (v) => (v as num?)?.toInt()),
      );
      return val;
    }, fieldKeyMap: const {'imageUrl': 'image_url', 'stayCount': 'stay_count'});

Map<String, dynamic> _$DestinationDtoToJson(_DestinationDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'country': instance.country,
      'image_url': instance.imageUrl,
      'stay_count': instance.stayCount,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Destinations matching [query]; an empty query returns popular ones.

@ProviderFor(destinations)
final destinationsProvider = DestinationsFamily._();

/// Destinations matching [query]; an empty query returns popular ones.

final class DestinationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Destination>>,
          List<Destination>,
          FutureOr<List<Destination>>
        >
    with
        $FutureModifier<List<Destination>>,
        $FutureProvider<List<Destination>> {
  /// Destinations matching [query]; an empty query returns popular ones.
  DestinationsProvider._({
    required DestinationsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'destinationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$destinationsHash();

  @override
  String toString() {
    return r'destinationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Destination>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Destination>> create(Ref ref) {
    final argument = this.argument as String;
    return destinations(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DestinationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$destinationsHash() => r'c5fbf3908957f144530b0956f59e3f9b5ee58775';

/// Destinations matching [query]; an empty query returns popular ones.

final class DestinationsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Destination>>, String> {
  DestinationsFamily._()
    : super(
        retry: null,
        name: r'destinationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Destinations matching [query]; an empty query returns popular ones.

  DestinationsProvider call(String query) =>
      DestinationsProvider._(argument: query, from: this);

  @override
  String toString() => r'destinationsProvider';
}
