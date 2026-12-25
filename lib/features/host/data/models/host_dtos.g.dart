// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'host_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HostDashboardDto _$HostDashboardDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_HostDashboardDto',
      json,
      ($checkedConvert) {
        final val = _HostDashboardDto(
          pendingRequests: $checkedConvert(
            'pending_requests',
            (v) => (v as num).toInt(),
          ),
          upcomingStays: $checkedConvert(
            'upcoming_stays',
            (v) => (v as num).toInt(),
          ),
          occupancyPercent: $checkedConvert(
            'occupancy_percent',
            (v) => (v as num).toInt(),
          ),
          monthEarnings: $checkedConvert(
            'month_earnings',
            (v) => Money.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'pendingRequests': 'pending_requests',
        'upcomingStays': 'upcoming_stays',
        'occupancyPercent': 'occupancy_percent',
        'monthEarnings': 'month_earnings',
      },
    );

Map<String, dynamic> _$HostDashboardDtoToJson(_HostDashboardDto instance) =>
    <String, dynamic>{
      'pending_requests': instance.pendingRequests,
      'upcoming_stays': instance.upcomingStays,
      'occupancy_percent': instance.occupancyPercent,
      'month_earnings': instance.monthEarnings.toJson(),
    };

_HostPropertyDto _$HostPropertyDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_HostPropertyDto', json, ($checkedConvert) {
      final val = _HostPropertyDto(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        type: $checkedConvert('type', (v) => v as String),
        address: $checkedConvert('address', (v) => v as String),
        city: $checkedConvert('city', (v) => v as String),
        country: $checkedConvert('country', (v) => v as String),
        status: $checkedConvert('status', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String? ?? ''),
        photoUrls: $checkedConvert(
          'photo_urls',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
        ),
      );
      return val;
    }, fieldKeyMap: const {'photoUrls': 'photo_urls'});

Map<String, dynamic> _$HostPropertyDtoToJson(_HostPropertyDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'address': instance.address,
      'city': instance.city,
      'country': instance.country,
      'status': instance.status,
      'description': instance.description,
      'photo_urls': instance.photoUrls,
    };

_HostRoomDto _$HostRoomDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_HostRoomDto',
  json,
  ($checkedConvert) {
    final val = _HostRoomDto(
      id: $checkedConvert('id', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      maxGuests: $checkedConvert('max_guests', (v) => (v as num).toInt()),
      units: $checkedConvert('units', (v) => (v as num).toInt()),
      pricePerNight: $checkedConvert(
        'price_per_night',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'maxGuests': 'max_guests',
    'pricePerNight': 'price_per_night',
  },
);

Map<String, dynamic> _$HostRoomDtoToJson(_HostRoomDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'max_guests': instance.maxGuests,
      'units': instance.units,
      'price_per_night': instance.pricePerNight.toJson(),
    };

_CalendarDayDto _$CalendarDayDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CalendarDayDto', json, ($checkedConvert) {
      final val = _CalendarDayDto(
        date: $checkedConvert(
          'date',
          (v) => const DateOnlyConverter().fromJson(v as String),
        ),
        booked: $checkedConvert('booked', (v) => (v as num).toInt()),
        available: $checkedConvert('available', (v) => (v as num).toInt()),
        price: $checkedConvert(
          'price',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
        closed: $checkedConvert('closed', (v) => v as bool? ?? false),
      );
      return val;
    });

Map<String, dynamic> _$CalendarDayDtoToJson(_CalendarDayDto instance) =>
    <String, dynamic>{
      'date': const DateOnlyConverter().toJson(instance.date),
      'booked': instance.booked,
      'available': instance.available,
      'price': instance.price.toJson(),
      'closed': instance.closed,
    };

_HostSlotDto _$HostSlotDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_HostSlotDto', json, ($checkedConvert) {
      final val = _HostSlotDto(
        id: $checkedConvert('id', (v) => v as String),
        startMinute: $checkedConvert('start_minute', (v) => (v as num).toInt()),
        hours: $checkedConvert('hours', (v) => (v as num).toInt()),
        price: $checkedConvert(
          'price',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
        active: $checkedConvert('active', (v) => v as bool? ?? true),
      );
      return val;
    }, fieldKeyMap: const {'startMinute': 'start_minute'});

Map<String, dynamic> _$HostSlotDtoToJson(_HostSlotDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'start_minute': instance.startMinute,
      'hours': instance.hours,
      'price': instance.price.toJson(),
      'active': instance.active,
    };

_PayoutDto _$PayoutDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PayoutDto', json, ($checkedConvert) {
      final val = _PayoutDto(
        date: $checkedConvert(
          'date',
          (v) => const DateOnlyConverter().fromJson(v as String),
        ),
        amount: $checkedConvert(
          'amount',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
        status: $checkedConvert('status', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$PayoutDtoToJson(_PayoutDto instance) =>
    <String, dynamic>{
      'date': const DateOnlyConverter().toJson(instance.date),
      'amount': instance.amount.toJson(),
      'status': instance.status,
    };

_HostEarningsDto _$HostEarningsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_HostEarningsDto', json, ($checkedConvert) {
      final val = _HostEarningsDto(
        available: $checkedConvert(
          'available',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
        pending: $checkedConvert(
          'pending',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
        payouts: $checkedConvert(
          'payouts',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => PayoutDto.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <PayoutDto>[],
        ),
        payoutAccountLabel: $checkedConvert(
          'payout_account_label',
          (v) => v as String?,
        ),
      );
      return val;
    }, fieldKeyMap: const {'payoutAccountLabel': 'payout_account_label'});

Map<String, dynamic> _$HostEarningsDtoToJson(_HostEarningsDto instance) =>
    <String, dynamic>{
      'available': instance.available.toJson(),
      'pending': instance.pending.toJson(),
      'payouts': instance.payouts.map((e) => e.toJson()).toList(),
      'payout_account_label': instance.payoutAccountLabel,
    };
