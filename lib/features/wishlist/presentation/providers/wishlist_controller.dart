import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/analytics/analytics_service.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/wishlist/data/wishlist_repository.dart';

part 'wishlist_controller.g.dart';

@Riverpod(keepAlive: true)
Future<List<PropertySummary>> wishlist(Ref ref) async {
  if (ref.watch(currentUserIdProvider) == null) return const [];
  return ref.watch(wishlistRepositoryProvider).all();
}

/// Ids of saved properties. Kept apart from the list, so that a tap on one
/// heart updates that heart only.
@Riverpod(keepAlive: true)
class SavedPropertyIds extends _$SavedPropertyIds {
  @override
  Set<String> build() => {
    for (final property
        in ref.watch(wishlistProvider).value ?? const <PropertySummary>[])
      property.id,
  };

  /// Updates at once and rolls back when the server refuses.
  Future<void> toggle(String propertyId) async {
    final save = !state.contains(propertyId);
    _set(propertyId, save);
    try {
      await ref
          .read(wishlistRepositoryProvider)
          .setSaved(propertyId, saved: save);
    } on Object {
      _set(propertyId, !save);
      rethrow;
    }
    if (save) {
      ref.read(analyticsProvider).track(AnalyticsEvent.addToWishlist, {
        'property_id': propertyId,
      });
    }
    ref.invalidate(wishlistProvider);
  }

  void _set(String id, bool saved) =>
      state = saved ? {...state, id} : ({...state}..remove(id));
}
