import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/app_constants.dart';

part 'app_database.g.dart';

/// Snapshots of recently viewed properties, readable offline.
class RecentProperties extends Table {
  TextColumn get propertyId => text()();
  TextColumn get snapshot => text()();
  DateTimeColumn get viewedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {propertyId};
}

class RecentSearches extends Table {
  TextColumn get query => text()();
  DateTimeColumn get searchedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {query};
}

/// Last known API payloads for screens that must work offline.
class CachedResponses extends Table {
  TextColumn get cacheKey => text()();
  TextColumn get payload => text()();
  DateTimeColumn get storedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {cacheKey};
}

/// Non-sensitive offline data. Never store tokens or payment details here:
/// this file is not encrypted.
@DriftDatabase(tables: [RecentProperties, RecentSearches, CachedResponses])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'travluv'));

  @override
  int get schemaVersion => 1;

  Future<void> saveRecentProperty(String id, String snapshot) =>
      transaction(() async {
        await into(recentProperties).insertOnConflictUpdate(
          RecentPropertiesCompanion.insert(
            propertyId: id,
            snapshot: snapshot,
            viewedAt: DateTime.now(),
          ),
        );
        final keep = selectOnly(recentProperties)
          ..addColumns([recentProperties.propertyId])
          ..orderBy([OrderingTerm.desc(recentProperties.viewedAt)])
          ..limit(AppConstants.recentItemLimit);
        await (delete(
          recentProperties,
        )..where((row) => row.propertyId.isNotInQuery(keep))).go();
      });

  Stream<List<String>> watchRecentProperties() =>
      (select(recentProperties)
            ..orderBy([(row) => OrderingTerm.desc(row.viewedAt)]))
          .map((row) => row.snapshot)
          .watch();

  Future<void> saveRecentSearch(String query) => transaction(() async {
    await into(recentSearches).insertOnConflictUpdate(
      RecentSearchesCompanion.insert(query: query, searchedAt: DateTime.now()),
    );
    final keep = selectOnly(recentSearches)
      ..addColumns([recentSearches.query])
      ..orderBy([OrderingTerm.desc(recentSearches.searchedAt)])
      ..limit(AppConstants.recentItemLimit);
    await (delete(
      recentSearches,
    )..where((row) => row.query.isNotInQuery(keep))).go();
  });

  Stream<List<String>> watchRecentSearches() =>
      (select(recentSearches)
            ..orderBy([(row) => OrderingTerm.desc(row.searchedAt)]))
          .map((row) => row.query)
          .watch();

  Future<void> saveResponse(String key, String payload) =>
      into(cachedResponses).insertOnConflictUpdate(
        CachedResponsesCompanion.insert(
          cacheKey: key,
          payload: payload,
          storedAt: DateTime.now(),
        ),
      );

  Future<String?> readResponse(String key) async => (await (select(
    cachedResponses,
  )..where((row) => row.cacheKey.equals(key))).getSingleOrNull())?.payload;

  Future<int> deleteResponsesOlderThan(Duration age) =>
      (delete(cachedResponses)..where(
            (row) =>
                row.storedAt.isSmallerThanValue(DateTime.now().subtract(age)),
          ))
          .go();

  /// Removes everything that belongs to the signed-in person.
  Future<void> clearUserData() => transaction(() async {
    await delete(recentProperties).go();
    await delete(recentSearches).go();
    await delete(cachedResponses).go();
  });
}

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}
