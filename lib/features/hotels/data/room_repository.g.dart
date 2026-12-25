// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RoomDto _$RoomDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RoomDto',
  json,
  ($checkedConvert) {
    final val = _RoomDto(
      id: $checkedConvert('id', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      maxGuests: $checkedConvert('max_guests', (v) => (v as num).toInt()),
      available: $checkedConvert('available', (v) => (v as num).toInt()),
      pricePerNight: $checkedConvert(
        'price_per_night',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      thumbnailUrl: $checkedConvert('thumbnail_url', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'maxGuests': 'max_guests',
    'pricePerNight': 'price_per_night',
    'thumbnailUrl': 'thumbnail_url',
  },
);

Map<String, dynamic> _$RoomDtoToJson(_RoomDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'max_guests': instance.maxGuests,
  'available': instance.available,
  'price_per_night': instance.pricePerNight.toJson(),
  'thumbnail_url': instance.thumbnailUrl,
};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Rooms for the dates. The numbers are a snapshot: the backend checks the
/// inventory again, atomically, when a booking is created.

@ProviderFor(availableRooms)
final availableRoomsProvider = AvailableRoomsFamily._();

/// Rooms for the dates. The numbers are a snapshot: the backend checks the
/// inventory again, atomically, when a booking is created.

final class AvailableRoomsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Room>>,
          List<Room>,
          FutureOr<List<Room>>
        >
    with $FutureModifier<List<Room>>, $FutureProvider<List<Room>> {
  /// Rooms for the dates. The numbers are a snapshot: the backend checks the
  /// inventory again, atomically, when a booking is created.
  AvailableRoomsProvider._({
    required AvailableRoomsFamily super.from,
    required RoomQuery super.argument,
  }) : super(
         retry: null,
         name: r'availableRoomsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$availableRoomsHash();

  @override
  String toString() {
    return r'availableRoomsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Room>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Room>> create(Ref ref) {
    final argument = this.argument as RoomQuery;
    return availableRooms(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AvailableRoomsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$availableRoomsHash() => r'a53da7f82b44c73b5bacaa0a9d494e8dabfa914d';

/// Rooms for the dates. The numbers are a snapshot: the backend checks the
/// inventory again, atomically, when a booking is created.

final class AvailableRoomsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Room>>, RoomQuery> {
  AvailableRoomsFamily._()
    : super(
        retry: null,
        name: r'availableRoomsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Rooms for the dates. The numbers are a snapshot: the backend checks the
  /// inventory again, atomically, when a booking is created.

  AvailableRoomsProvider call(RoomQuery query) =>
      AvailableRoomsProvider._(argument: query, from: this);

  @override
  String toString() => r'availableRoomsProvider';
}
