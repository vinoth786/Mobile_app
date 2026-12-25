import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/core/storage/app_database.dart';
import 'package:travluv/core/utils/time_zones.dart';
import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';

part 'search_controller.g.dart';

@riverpod
Stream<List<String>> recentSearches(Ref ref) =>
    ref.watch(appDatabaseProvider).watchRecentSearches();

/// Criteria being edited on the search tab.
@Riverpod(keepAlive: true)
class StaySearchController extends _$StaySearchController {
  @override
  StayFilter build() {
    final today = TimeZones.today(
      ref.watch(appSettingsControllerProvider.select((s) => s.timezone)),
    );
    return StayFilter(
      checkIn: today,
      checkOut: today.add(const Duration(days: 1)),
      date: today,
    );
  }

  void setQuery(String query) => state = state.copyWith(query: query);

  void setKind(StayKind kind) => state = state.copyWith(kind: kind);

  void setDates(DateTime checkIn, DateTime checkOut) =>
      state = state.copyWith(checkIn: checkIn, checkOut: checkOut);

  void setDate(DateTime date) => state = state.copyWith(date: date);

  void setHours(int hours) =>
      state = state.copyWith(hours: HourlyStayPolicy.clampHours(hours));

  void setGuests(int guests) => state = state.copyWith(guests: guests);

  void setRooms(int rooms) => state = state.copyWith(rooms: rooms);

  void toggleType(PropertyType type) => state = state.copyWith(
    types: state.types.contains(type)
        ? ({...state.types}..remove(type))
        : {...state.types, type},
  );

  Future<void> rememberQuery() async {
    final query = state.query.trim();
    if (query.isEmpty) return;
    await ref.read(appDatabaseProvider).saveRecentSearch(query);
  }
}
