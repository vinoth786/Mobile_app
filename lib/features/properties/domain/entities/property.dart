import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/shared/models/geo_point.dart';
import 'package:travluv/shared/models/money.dart';

part 'property.freezed.dart';

enum PropertyType { hotel, homestay, villa, apartment, resort, hostel, other }

/// What a listing card needs, and nothing more.
@freezed
abstract class PropertySummary with _$PropertySummary {
  const factory PropertySummary({
    required String id,
    required String name,
    required PropertyType type,
    required String city,
    required String country,

    /// Card-sized image. The full-resolution photos are only in the details.
    String? thumbnailUrl,
    Money? pricePerNight,

    /// Lowest price of an hourly slot; `null` when not offered.
    Money? hourlyPriceFrom,
    double? rating,
    @Default(0) int reviewCount,
    GeoPoint? location,
  }) = _PropertySummary;
}

@freezed
abstract class PropertyDetails with _$PropertyDetails {
  const factory PropertyDetails({
    required PropertySummary summary,
    required String description,

    /// IANA zone of the property. All stay times are shown in it.
    required String timezone,
    @Default(<String>[]) List<String> photoUrls,
    @Default(<String>[]) List<String> amenities,
    String? address,
    String? hostName,
    String? videoUrl,
  }) = _PropertyDetails;
  const PropertyDetails._();

  bool get offersHourlyStays => summary.hourlyPriceFrom != null;
}
