// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'experience_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExperienceDto _$ExperienceDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_ExperienceDto',
  json,
  ($checkedConvert) {
    final val = _ExperienceDto(
      id: $checkedConvert('id', (v) => v as String),
      title: $checkedConvert('title', (v) => v as String),
      city: $checkedConvert('city', (v) => v as String),
      imageUrl: $checkedConvert('image_url', (v) => v as String?),
      imageWidth: $checkedConvert('image_width', (v) => (v as num?)?.toInt()),
      imageHeight: $checkedConvert('image_height', (v) => (v as num?)?.toInt()),
      priceFrom: $checkedConvert(
        'price_from',
        (v) => v == null ? null : Money.fromJson(v as Map<String, dynamic>),
      ),
      rating: $checkedConvert('rating', (v) => (v as num?)?.toDouble()),
      durationMinutes: $checkedConvert(
        'duration_minutes',
        (v) => (v as num?)?.toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'imageUrl': 'image_url',
    'imageWidth': 'image_width',
    'imageHeight': 'image_height',
    'priceFrom': 'price_from',
    'durationMinutes': 'duration_minutes',
  },
);

Map<String, dynamic> _$ExperienceDtoToJson(_ExperienceDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'city': instance.city,
      'image_url': instance.imageUrl,
      'image_width': instance.imageWidth,
      'image_height': instance.imageHeight,
      'price_from': instance.priceFrom?.toJson(),
      'rating': instance.rating,
      'duration_minutes': instance.durationMinutes,
    };
