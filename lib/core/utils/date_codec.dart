import 'package:json_annotation/json_annotation.dart';

/// `yyyy-MM-dd`, used for calendar dates that have no time or zone.
class DateOnlyConverter implements JsonConverter<DateTime, String> {
  const DateOnlyConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse('${json}T00:00:00Z');

  @override
  String toJson(DateTime date) => dateOnly(date);
}

/// RFC 3339 instants, kept in UTC inside the app.
class UtcDateTimeConverter implements JsonConverter<DateTime, String> {
  const UtcDateTimeConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse(json).toUtc();

  @override
  String toJson(DateTime instant) => instant.toUtc().toIso8601String();
}

String dateOnly(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
