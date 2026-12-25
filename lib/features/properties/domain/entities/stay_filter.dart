import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';

part 'stay_filter.freezed.dart';

enum StayKind { overnight, hourly }

/// Search criteria. Also the key of the result list provider, and stored in
/// the URL so that a search can be shared and survives a restart.
@freezed
abstract class StayFilter with _$StayFilter {
  const factory StayFilter({
    @Default('') String query,
    String? destinationId,
    @Default(<PropertyType>{}) Set<PropertyType> types,
    @Default(StayKind.overnight) StayKind kind,
    DateTime? checkIn,
    DateTime? checkOut,

    /// Calendar date of an hourly stay.
    DateTime? date,
    @Default(HourlyStayPolicy.minHours) int hours,
    @Default(1) int guests,
    @Default(1) int rooms,
  }) = _StayFilter;
  const StayFilter._();

  factory StayFilter.fromQuery(Map<String, String> query) => StayFilter(
    query: query['q'] ?? '',
    destinationId: query['destination_id'],
    types: {
      for (final raw in (query['types'] ?? '').split(','))
        ?enumFromApiOrNull(PropertyType.values, raw),
    },
    kind: enumFromApi(StayKind.values, query['kind'], StayKind.overnight),
    checkIn: _date(query['check_in']),
    checkOut: _date(query['check_out']),
    date: _date(query['date']),
    hours: HourlyStayPolicy.clampHours(int.tryParse(query['hours'] ?? '')),
    guests: _count(query['guests']),
    rooms: _count(query['rooms']),
  );

  bool get isHourly => kind == StayKind.hourly;

  /// Used for both the API request and the route.
  Map<String, String> toQuery() => {
    if (query.isNotEmpty) 'q': query,
    'destination_id': ?destinationId,
    if (types.isNotEmpty) 'types': types.map(enumToApi).join(','),
    'kind': kind.name,
    if (isHourly) ...{
      if (date != null) 'date': dateOnly(date!),
      'hours': '$hours',
    } else ...{
      if (checkIn != null) 'check_in': dateOnly(checkIn!),
      if (checkOut != null) 'check_out': dateOnly(checkOut!),
    },
    'guests': '$guests',
    'rooms': '$rooms',
  };

  static DateTime? _date(String? raw) =>
      raw == null ? null : DateTime.tryParse('${raw}T00:00:00Z');

  static int _count(String? raw) => (int.tryParse(raw ?? '') ?? 1).clamp(1, 20);
}
