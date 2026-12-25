// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OvernightStayDto _$OvernightStayDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'OvernightStayDto',
      json,
      ($checkedConvert) {
        final val = OvernightStayDto(
          checkIn: $checkedConvert(
            'check_in',
            (v) => const DateOnlyConverter().fromJson(v as String),
          ),
          checkOut: $checkedConvert(
            'check_out',
            (v) => const DateOnlyConverter().fromJson(v as String),
          ),
          $type: $checkedConvert('kind', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'checkIn': 'check_in',
        'checkOut': 'check_out',
        r'$type': 'kind',
      },
    );

Map<String, dynamic> _$OvernightStayDtoToJson(OvernightStayDto instance) =>
    <String, dynamic>{
      'check_in': const DateOnlyConverter().toJson(instance.checkIn),
      'check_out': const DateOnlyConverter().toJson(instance.checkOut),
      'kind': instance.$type,
    };

HourlyStayDto _$HourlyStayDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'HourlyStayDto',
      json,
      ($checkedConvert) {
        final val = HourlyStayDto(
          slotId: $checkedConvert('slot_id', (v) => v as String),
          startsAt: $checkedConvert(
            'starts_at',
            (v) => const UtcDateTimeConverter().fromJson(v as String),
          ),
          endsAt: $checkedConvert(
            'ends_at',
            (v) => const UtcDateTimeConverter().fromJson(v as String),
          ),
          $type: $checkedConvert('kind', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'slotId': 'slot_id',
        'startsAt': 'starts_at',
        'endsAt': 'ends_at',
        r'$type': 'kind',
      },
    );

Map<String, dynamic> _$HourlyStayDtoToJson(HourlyStayDto instance) =>
    <String, dynamic>{
      'slot_id': instance.slotId,
      'starts_at': const UtcDateTimeConverter().toJson(instance.startsAt),
      'ends_at': const UtcDateTimeConverter().toJson(instance.endsAt),
      'kind': instance.$type,
    };

_QuoteLineDto _$QuoteLineDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_QuoteLineDto', json, ($checkedConvert) {
      final val = _QuoteLineDto(
        label: $checkedConvert('label', (v) => v as String),
        amount: $checkedConvert(
          'amount',
          (v) => Money.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$QuoteLineDtoToJson(_QuoteLineDto instance) =>
    <String, dynamic>{
      'label': instance.label,
      'amount': instance.amount.toJson(),
    };

_QuoteDto _$QuoteDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_QuoteDto',
  json,
  ($checkedConvert) {
    final val = _QuoteDto(
      id: $checkedConvert('id', (v) => v as String),
      propertyName: $checkedConvert('property_name', (v) => v as String),
      timezone: $checkedConvert('timezone', (v) => v as String),
      lines: $checkedConvert(
        'lines',
        (v) => (v as List<dynamic>)
            .map((e) => QuoteLineDto.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      total: $checkedConvert(
        'total',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      cancellationPolicy: $checkedConvert(
        'cancellation_policy',
        (v) => v as String?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'propertyName': 'property_name',
    'cancellationPolicy': 'cancellation_policy',
  },
);

Map<String, dynamic> _$QuoteDtoToJson(_QuoteDto instance) => <String, dynamic>{
  'id': instance.id,
  'property_name': instance.propertyName,
  'timezone': instance.timezone,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'total': instance.total.toJson(),
  'cancellation_policy': instance.cancellationPolicy,
};

_BookingDto _$BookingDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_BookingDto',
  json,
  ($checkedConvert) {
    final val = _BookingDto(
      id: $checkedConvert('id', (v) => v as String),
      reference: $checkedConvert('reference', (v) => v as String),
      propertyId: $checkedConvert('property_id', (v) => v as String),
      propertyName: $checkedConvert('property_name', (v) => v as String),
      timezone: $checkedConvert('timezone', (v) => v as String),
      stay: $checkedConvert(
        'stay',
        (v) => StayPeriodDto.fromJson(v as Map<String, dynamic>),
      ),
      guests: $checkedConvert('guests', (v) => (v as num).toInt()),
      rooms: $checkedConvert('rooms', (v) => (v as num).toInt()),
      total: $checkedConvert(
        'total',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      status: $checkedConvert('status', (v) => v as String),
      paymentStatus: $checkedConvert('payment_status', (v) => v as String),
      thumbnailUrl: $checkedConvert('thumbnail_url', (v) => v as String?),
      guestName: $checkedConvert('guest_name', (v) => v as String?),
      canCancel: $checkedConvert('can_cancel', (v) => v as bool? ?? false),
      canReview: $checkedConvert('can_review', (v) => v as bool? ?? false),
    );
    return val;
  },
  fieldKeyMap: const {
    'propertyId': 'property_id',
    'propertyName': 'property_name',
    'paymentStatus': 'payment_status',
    'thumbnailUrl': 'thumbnail_url',
    'guestName': 'guest_name',
    'canCancel': 'can_cancel',
    'canReview': 'can_review',
  },
);

Map<String, dynamic> _$BookingDtoToJson(_BookingDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reference': instance.reference,
      'property_id': instance.propertyId,
      'property_name': instance.propertyName,
      'timezone': instance.timezone,
      'stay': instance.stay.toJson(),
      'guests': instance.guests,
      'rooms': instance.rooms,
      'total': instance.total.toJson(),
      'status': instance.status,
      'payment_status': instance.paymentStatus,
      'thumbnail_url': instance.thumbnailUrl,
      'guest_name': instance.guestName,
      'can_cancel': instance.canCancel,
      'can_review': instance.canReview,
    };
