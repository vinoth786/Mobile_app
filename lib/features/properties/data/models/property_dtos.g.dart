// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PropertySummaryDto _$PropertySummaryDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_PropertySummaryDto',
      json,
      ($checkedConvert) {
        final val = _PropertySummaryDto(
          id: $checkedConvert('id', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          type: $checkedConvert('type', (v) => v as String),
          city: $checkedConvert('city', (v) => v as String),
          country: $checkedConvert('country', (v) => v as String),
          thumbnailUrl: $checkedConvert('thumbnail_url', (v) => v as String?),
          pricePerNight: $checkedConvert(
            'price_per_night',
            (v) => v == null ? null : Money.fromJson(v as Map<String, dynamic>),
          ),
          hourlyPriceFrom: $checkedConvert(
            'hourly_price_from',
            (v) => v == null ? null : Money.fromJson(v as Map<String, dynamic>),
          ),
          rating: $checkedConvert('rating', (v) => (v as num?)?.toDouble()),
          reviewCount: $checkedConvert(
            'review_count',
            (v) => (v as num?)?.toInt() ?? 0,
          ),
          latitude: $checkedConvert('latitude', (v) => (v as num?)?.toDouble()),
          longitude: $checkedConvert(
            'longitude',
            (v) => (v as num?)?.toDouble(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'thumbnailUrl': 'thumbnail_url',
        'pricePerNight': 'price_per_night',
        'hourlyPriceFrom': 'hourly_price_from',
        'reviewCount': 'review_count',
      },
    );

Map<String, dynamic> _$PropertySummaryDtoToJson(_PropertySummaryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'city': instance.city,
      'country': instance.country,
      'thumbnail_url': instance.thumbnailUrl,
      'price_per_night': instance.pricePerNight?.toJson(),
      'hourly_price_from': instance.hourlyPriceFrom?.toJson(),
      'rating': instance.rating,
      'review_count': instance.reviewCount,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_PropertyDetailsDto _$PropertyDetailsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_PropertyDetailsDto',
      json,
      ($checkedConvert) {
        final val = _PropertyDetailsDto(
          summary: $checkedConvert(
            'summary',
            (v) => PropertySummaryDto.fromJson(v as Map<String, dynamic>),
          ),
          timezone: $checkedConvert('timezone', (v) => v as String),
          description: $checkedConvert(
            'description',
            (v) => v as String? ?? '',
          ),
          photoUrls: $checkedConvert(
            'photo_urls',
            (v) =>
                (v as List<dynamic>?)?.map((e) => e as String).toList() ??
                const <String>[],
          ),
          amenities: $checkedConvert(
            'amenities',
            (v) =>
                (v as List<dynamic>?)?.map((e) => e as String).toList() ??
                const <String>[],
          ),
          address: $checkedConvert('address', (v) => v as String?),
          hostName: $checkedConvert('host_name', (v) => v as String?),
          videoUrl: $checkedConvert('video_url', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'photoUrls': 'photo_urls',
        'hostName': 'host_name',
        'videoUrl': 'video_url',
      },
    );

Map<String, dynamic> _$PropertyDetailsDtoToJson(_PropertyDetailsDto instance) =>
    <String, dynamic>{
      'summary': instance.summary.toJson(),
      'timezone': instance.timezone,
      'description': instance.description,
      'photo_urls': instance.photoUrls,
      'amenities': instance.amenities,
      'address': instance.address,
      'host_name': instance.hostName,
      'video_url': instance.videoUrl,
    };

_DirectionsDto _$DirectionsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DirectionsDto', json, ($checkedConvert) {
      final val = _DirectionsDto(
        encodedPolyline: $checkedConvert(
          'encoded_polyline',
          (v) => v as String,
        ),
      );
      return val;
    }, fieldKeyMap: const {'encodedPolyline': 'encoded_polyline'});

Map<String, dynamic> _$DirectionsDtoToJson(_DirectionsDto instance) =>
    <String, dynamic>{'encoded_polyline': instance.encodedPolyline};
