// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_stay_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HourlySlotDto _$HourlySlotDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_HourlySlotDto',
      json,
      ($checkedConvert) {
        final val = _HourlySlotDto(
          id: $checkedConvert('id', (v) => v as String),
          roomId: $checkedConvert('room_id', (v) => v as String),
          roomName: $checkedConvert('room_name', (v) => v as String),
          startsAt: $checkedConvert(
            'starts_at',
            (v) => const UtcDateTimeConverter().fromJson(v as String),
          ),
          endsAt: $checkedConvert(
            'ends_at',
            (v) => const UtcDateTimeConverter().fromJson(v as String),
          ),
          price: $checkedConvert(
            'price',
            (v) => Money.fromJson(v as Map<String, dynamic>),
          ),
          available: $checkedConvert('available', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'roomId': 'room_id',
        'roomName': 'room_name',
        'startsAt': 'starts_at',
        'endsAt': 'ends_at',
      },
    );

Map<String, dynamic> _$HourlySlotDtoToJson(_HourlySlotDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'room_name': instance.roomName,
      'starts_at': const UtcDateTimeConverter().toJson(instance.startsAt),
      'ends_at': const UtcDateTimeConverter().toJson(instance.endsAt),
      'price': instance.price.toJson(),
      'available': instance.available,
    };

_HourlyAvailabilityDto _$HourlyAvailabilityDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_HourlyAvailabilityDto', json, ($checkedConvert) {
  final val = _HourlyAvailabilityDto(
    slots: $checkedConvert(
      'slots',
      (v) => (v as List<dynamic>)
          .map((e) => HourlySlotDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    bookingWindowDays: $checkedConvert(
      'booking_window_days',
      (v) => (v as num?)?.toInt() ?? HourlyStayPolicy.defaultWindowDays,
    ),
  );
  return val;
}, fieldKeyMap: const {'bookingWindowDays': 'booking_window_days'});

Map<String, dynamic> _$HourlyAvailabilityDtoToJson(
  _HourlyAvailabilityDto instance,
) => <String, dynamic>{
  'slots': instance.slots.map((e) => e.toJson()).toList(),
  'booking_window_days': instance.bookingWindowDays,
};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(hourlyAvailability)
final hourlyAvailabilityProvider = HourlyAvailabilityFamily._();

final class HourlyAvailabilityProvider
    extends
        $FunctionalProvider<
          AsyncValue<HourlyAvailability>,
          HourlyAvailability,
          FutureOr<HourlyAvailability>
        >
    with
        $FutureModifier<HourlyAvailability>,
        $FutureProvider<HourlyAvailability> {
  HourlyAvailabilityProvider._({
    required HourlyAvailabilityFamily super.from,
    required HourlyQuery super.argument,
  }) : super(
         retry: null,
         name: r'hourlyAvailabilityProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hourlyAvailabilityHash();

  @override
  String toString() {
    return r'hourlyAvailabilityProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<HourlyAvailability> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HourlyAvailability> create(Ref ref) {
    final argument = this.argument as HourlyQuery;
    return hourlyAvailability(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HourlyAvailabilityProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hourlyAvailabilityHash() =>
    r'eccbfbfe8e5b8719650fa05d5bdf27b2e775aad1';

final class HourlyAvailabilityFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<HourlyAvailability>, HourlyQuery> {
  HourlyAvailabilityFamily._()
    : super(
        retry: null,
        name: r'hourlyAvailabilityProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HourlyAvailabilityProvider call(HourlyQuery query) =>
      HourlyAvailabilityProvider._(argument: query, from: this);

  @override
  String toString() => r'hourlyAvailabilityProvider';
}
