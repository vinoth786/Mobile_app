import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/features/properties/data/models/property_dtos.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';

part 'wishlist_repository.g.dart';

class WishlistRepository {
  const WishlistRepository(this._api);

  final ApiClient _api;

  Future<List<PropertySummary>> all() async {
    final items = await _api.getList(
      ApiEndpoints.wishlist,
      PropertySummaryDto.fromJson,
    );
    return [for (final item in items) item.toEntity()];
  }

  /// PUT and DELETE are idempotent, so tapping twice is harmless.
  Future<void> setSaved(String propertyId, {required bool saved}) => _api
      .command(saved ? 'PUT' : 'DELETE', ApiEndpoints.wishlistItem(propertyId));
}

@Riverpod(keepAlive: true)
WishlistRepository wishlistRepository(Ref ref) =>
    WishlistRepository(ref.watch(apiClientProvider));
