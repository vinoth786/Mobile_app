import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/location/location_service.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/properties/data/repositories/property_repository_impl.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/shared/models/geo_point.dart';
import 'package:travluv/shared/models/paged_state.dart';

part 'property_providers.g.dart';

@riverpod
class PropertySearch extends _$PropertySearch
    with PaginationMixin<PropertySummary> {
  @override
  Future<PagedState<PropertySummary>> build(StayFilter filter) => loadFirst();

  @override
  Future<Paged<PropertySummary>> fetchPage(String? cursor) => ref
      .read(propertyRepositoryProvider)
      .search(filter, cursor: cursor, cancelToken: ref.cancelToken());
}

@riverpod
Future<List<PropertySummary>> featuredProperties(Ref ref) => ref
    .watch(propertyRepositoryProvider)
    .featured(cancelToken: ref.cancelToken());

@riverpod
Future<PropertyDetails> propertyDetails(Ref ref, String id) => ref
    .watch(propertyRepositoryProvider)
    .details(id, cancelToken: ref.cancelToken());

@riverpod
Stream<List<PropertySummary>> recentlyViewed(Ref ref) =>
    ref.watch(propertyRepositoryProvider).watchRecentlyViewed();

typedef NearbyStays = ({
  GeoPoint center,
  String? city,
  List<PropertySummary> stays,
});

/// Triggers the location prompt, so watch it only on the nearby screen.
@riverpod
Future<NearbyStays> nearbyStays(Ref ref) async {
  final cancelToken = ref.cancelToken();
  final location = ref.watch(locationServiceProvider);
  final repository = ref.watch(propertyRepositoryProvider);
  final center = await location.current();
  final (city, stays) = await (
    location.cityName(center),
    repository.nearby(center, cancelToken: cancelToken),
  ).wait;
  return (center: center, city: city, stays: stays);
}

@riverpod
class PropertyRoute extends _$PropertyRoute {
  @override
  List<GeoPoint> build(String propertyId) => const [];

  /// Started by a button, because it needs the location of the user.
  Future<void> load() async {
    final cancelToken = ref.cancelToken();
    final repository = ref.read(propertyRepositoryProvider);
    final from = await ref.read(locationServiceProvider).current();
    final points = await repository.directions(
      propertyId,
      from: from,
      cancelToken: cancelToken,
    );
    if (ref.mounted) state = points;
  }
}
