import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';

/// Early feedback for the slot editor. The backend repeats these checks.
abstract final class SlotRules {
  static const _minutesPerDay = 24 * 60;

  static bool isValid({required int startMinute, required int hours}) =>
      startMinute >= 0 &&
      hours >= HourlyStayPolicy.minHours &&
      hours <= HourlyStayPolicy.maxHours &&
      startMinute + hours * 60 <= _minutesPerDay;

  /// Slots that only touch, such as 9–12 and 12–15, do not overlap.
  static bool overlaps(
    ({int startMinute, int hours}) a,
    ({int startMinute, int hours}) b,
  ) =>
      a.startMinute < b.startMinute + b.hours * 60 &&
      b.startMinute < a.startMinute + a.hours * 60;
}
