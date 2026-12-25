enum HourlyStayIssue { invalidDuration, dateInPast, dateTooFar }

/// Product rules for hourly stays, used to disable choices the backend would
/// reject. The backend enforces the same rules and owns the inventory.
abstract final class HourlyStayPolicy {
  static const minHours = 3;
  static const maxHours = 6;

  /// Used until the property's own window is loaded.
  static const defaultWindowDays = 30;

  static List<int> get durations => [
    for (var hours = minHours; hours <= maxHours; hours++) hours,
  ];

  static int clampHours(int? hours) =>
      (hours ?? minHours).clamp(minHours, maxHours);

  /// [date] and [today] are calendar dates at the property. Today is valid:
  /// same-day booking is a core use case.
  static HourlyStayIssue? validate({
    required DateTime date,
    required int hours,
    required DateTime today,
    int windowDays = defaultWindowDays,
  }) {
    if (hours < minHours || hours > maxHours) {
      return HourlyStayIssue.invalidDuration;
    }
    if (date.isBefore(today)) return HourlyStayIssue.dateInPast;
    if (date.isAfter(today.add(Duration(days: windowDays)))) {
      return HourlyStayIssue.dateTooFar;
    }
    return null;
  }
}
