import 'dart:convert';

import 'package:dio/dio.dart' show CancelToken;
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/core/storage/app_database.dart';
import 'package:travluv/features/properties/data/models/property_dtos.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/properties/domain/repositories/property_repository.dart';
import 'package:travluv/shared/models/geo_point.dart';

part 'property_repository_impl.g.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  const PropertyRepositoryImpl(this._api, this._database);

  final ApiClient _api;
  final AppDatabase _database;

  @override
  Future<Paged<PropertySummary>> search(
    StayFilter filter, {
    String? cursor,
    CancelToken? cancelToken,
  }) async {
    final page = await _api.getPage(
      ApiEndpoints.properties,
      PropertySummaryDto.fromJson,
      query: {
        ...filter.toQuery(),
        'cursor': cursor,
        'limit': AppConstants.pageSize,
      },
      cancelToken: cancelToken,
    );
    return page.map((item) => item.toEntity());
  }

  @override
  Future<List<PropertySummary>> featured({CancelToken? cancelToken}) async {
    final items = await _api.getList(
      ApiEndpoints.featuredProperties,
      PropertySummaryDto.fromJson,
      cancelToken: cancelToken,
    );
    return [for (final item in items) item.toEntity()];
  }

  @override
  Future<List<PropertySummary>> nearby(
    GeoPoint center, {
    CancelToken? cancelToken,
  }) async {
    final items = await _api.getList(
      ApiEndpoints.nearbyProperties,
      PropertySummaryDto.fromJson,
      // Two decimals are about 1 km: enough for a nearby search without
      // sending the exact position of the user.
      query: {
        'lat': center.latitude.toStringAsFixed(2),
        'lng': center.longitude.toStringAsFixed(2),
      },
      cancelToken: cancelToken,
    );
    return [for (final item in items) item.toEntity()];
  }

  @override
  Future<PropertyDetails> details(String id, {CancelToken? cancelToken}) async {
    final dto = await _api.getObject(
      ApiEndpoints.property(id),
      PropertyDetailsDto.fromJson,
      cancelToken: cancelToken,
    );
    await _database.saveRecentProperty(id, jsonEncode(dto.summary.toJson()));
    return dto.toEntity();
  }

  @override
  Stream<List<PropertySummary>> watchRecentlyViewed() =>
      _database.watchRecentProperties().map(
        (snapshots) => [
          for (final snapshot in snapshots)
            PropertySummaryDto.fromJson(
              jsonDecode(snapshot) as Map<String, dynamic>,
            ).toEntity(),
        ],
      );

  /// The backend calls the Directions API, so that the billable key stays on
  /// the server and out of the app.
  @override
  Future<List<GeoPoint>> directions(
    String propertyId, {
    required GeoPoint from,
    CancelToken? cancelToken,
  }) async {
    final dto = await _api.getObject(
      ApiEndpoints.propertyDirections(propertyId),
      DirectionsDto.fromJson,
      query: {'from_lat': from.latitude, 'from_lng': from.longitude},
      cancelToken: cancelToken,
    );
    return [
      for (final point in PolylinePoints.decodePolyline(dto.encodedPolyline))
        GeoPoint(point.latitude, point.longitude),
    ];
  }
}

@Riverpod(keepAlive: true)
PropertyRepository propertyRepository(Ref ref) => PropertyRepositoryImpl(
  ref.watch(apiClientProvider),
  ref.watch(appDatabaseProvider),
);
