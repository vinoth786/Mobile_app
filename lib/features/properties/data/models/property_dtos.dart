import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/shared/models/geo_point.dart';
import 'package:travluv/shared/models/money.dart';

part 'property_dtos.freezed.dart';
part 'property_dtos.g.dart';

@freezed
abstract class PropertySummaryDto with _$PropertySummaryDto {
  const factory PropertySummaryDto({
    required String id,
    required String name,
    required String type,
    required String city,
    required String country,
    String? thumbnailUrl,
    Money? pricePerNight,
    Money? hourlyPriceFrom,
    double? rating,
    @Default(0) int reviewCount,
    double? latitude,
    double? longitude,
  }) = _PropertySummaryDto;
  const PropertySummaryDto._();

  factory PropertySummaryDto.fromJson(Map<String, dynamic> json) =>
      _$PropertySummaryDtoFromJson(json);

  factory PropertySummaryDto.fromEntity(PropertySummary property) =>
      PropertySummaryDto(
        id: property.id,
        name: property.name,
        type: enumToApi(property.type),
        city: property.city,
        country: property.country,
        thumbnailUrl: property.thumbnailUrl,
        pricePerNight: property.pricePerNight,
        hourlyPriceFrom: property.hourlyPriceFrom,
        rating: property.rating,
        reviewCount: property.reviewCount,
        latitude: property.location?.latitude,
        longitude: property.location?.longitude,
      );

  PropertySummary toEntity() => PropertySummary(
    id: id,
    name: name,
    type: enumFromApi(PropertyType.values, type, PropertyType.other),
    city: city,
    country: country,
    thumbnailUrl: thumbnailUrl,
    pricePerNight: pricePerNight,
    hourlyPriceFrom: hourlyPriceFrom,
    rating: rating,
    reviewCount: reviewCount,
    location: latitude == null || longitude == null
        ? null
        : GeoPoint(latitude!, longitude!),
  );
}

@freezed
abstract class PropertyDetailsDto with _$PropertyDetailsDto {
  const factory PropertyDetailsDto({
    required PropertySummaryDto summary,
    required String timezone,
    @Default('') String description,
    @Default(<String>[]) List<String> photoUrls,
    @Default(<String>[]) List<String> amenities,
    String? address,
    String? hostName,
    String? videoUrl,
  }) = _PropertyDetailsDto;
  const PropertyDetailsDto._();

  factory PropertyDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$PropertyDetailsDtoFromJson(json);

  PropertyDetails toEntity() => PropertyDetails(
    summary: summary.toEntity(),
    description: description,
    timezone: timezone,
    photoUrls: photoUrls,
    amenities: amenities,
    address: address,
    hostName: hostName,
    videoUrl: videoUrl,
  );
}

@freezed
abstract class DirectionsDto with _$DirectionsDto {
  const factory DirectionsDto({required String encodedPolyline}) =
      _DirectionsDto;

  factory DirectionsDto.fromJson(Map<String, dynamic> json) =>
      _$DirectionsDtoFromJson(json);
}
