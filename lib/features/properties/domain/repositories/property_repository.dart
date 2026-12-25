import 'package:dio/dio.dart' show CancelToken;
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/shared/models/geo_point.dart';

abstract interface class PropertyRepository {
  Future<Paged<PropertySummary>> search(
    StayFilter filter, {
    String? cursor,
    CancelToken? cancelToken,
  });

  Future<List<PropertySummary>> featured({CancelToken? cancelToken});

  Future<List<PropertySummary>> nearby(
    GeoPoint center, {
    CancelToken? cancelToken,
  });

  /// Saves a snapshot to the "recently viewed" list on success.
  Future<PropertyDetails> details(String id, {CancelToken? cancelToken});

  Stream<List<PropertySummary>> watchRecentlyViewed();

  Future<List<GeoPoint>> directions(
    String propertyId, {
    required GeoPoint from,
    CancelToken? cancelToken,
  });
}
