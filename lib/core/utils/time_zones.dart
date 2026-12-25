import 'package:timezone/data/latest_10y.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Stay times are instants in UTC, always shown in the property's own zone: a
/// 2 PM slot in Goa is 2 PM for every traveller.
abstract final class TimeZones {
  static bool _ready = false;

  static void ensureInitialized() {
    if (_ready) return;
    tz_data.initializeTimeZones();
    _ready = true;
  }

  static DateTime inZone(DateTime instant, String zone) {
    ensureInitialized();
    return tz.TZDateTime.from(instant, _location(zone));
  }

  /// Calendar date at the property right now, for same-day booking.
  static DateTime today(String zone, {DateTime? now}) {
    final local = inZone(now ?? DateTime.now(), zone);
    return DateTime.utc(local.year, local.month, local.day);
  }

  static bool isKnown(String zone) {
    ensureInitialized();
    return tz.timeZoneDatabase.locations.containsKey(zone);
  }

  static tz.Location _location(String zone) =>
      tz.timeZoneDatabase.locations[zone] ?? tz.UTC;
}
