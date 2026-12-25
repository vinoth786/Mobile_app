import 'package:flutter_test/flutter_test.dart';
import 'package:travluv/features/host/domain/slot_rules.dart';
import 'package:travluv/features/hourly_stays/domain/entities/hourly_slot.dart';
import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';
import 'package:travluv/shared/models/money.dart';

void main() {
  final today = DateTime.utc(2030, 3, 10);

  test('offers three to six hours', () {
    expect(HourlyStayPolicy.durations, [3, 4, 5, 6]);
    expect(HourlyStayPolicy.clampHours(null), 3);
    expect(HourlyStayPolicy.clampHours(12), 6);
  });

  test('accepts today and the last day of the window', () {
    HourlyStayIssue? check(DateTime date, [int hours = 3]) =>
        HourlyStayPolicy.validate(
          date: date,
          hours: hours,
          today: today,
          windowDays: 7,
        );
    expect(check(today), isNull);
    expect(check(DateTime.utc(2030, 3, 17)), isNull);
    expect(check(DateTime.utc(2030, 3, 18)), HourlyStayIssue.dateTooFar);
    expect(check(DateTime.utc(2030, 3, 9)), HourlyStayIssue.dateInPast);
    expect(check(today, 2), HourlyStayIssue.invalidDuration);
    expect(check(today, 7), HourlyStayIssue.invalidDuration);
  });

  test('a slot must be in the future and have enough rooms', () {
    final slot = HourlySlot(
      id: 's',
      roomId: 'r',
      roomName: 'Room',
      start: today,
      end: today.add(const Duration(hours: 3)),
      price: const Money(minorUnits: 1, currency: 'INR'),
      available: 2,
    );
    final before = today.subtract(const Duration(minutes: 1));
    expect(slot.canBook(now: before, rooms: 2), isTrue);
    expect(slot.canBook(now: before, rooms: 3), isFalse);
    expect(slot.canBook(now: today, rooms: 1), isFalse);
  });

  group('host slots', () {
    test('must end on the same day', () {
      expect(SlotRules.isValid(startMinute: 18 * 60, hours: 6), isTrue);
      expect(SlotRules.isValid(startMinute: 19 * 60, hours: 6), isFalse);
      expect(SlotRules.isValid(startMinute: -1, hours: 3), isFalse);
    });

    test('may touch but not overlap', () {
      const morning = (startMinute: 9 * 60, hours: 3);
      expect(
        SlotRules.overlaps(morning, (startMinute: 12 * 60, hours: 3)),
        isFalse,
      );
      expect(
        SlotRules.overlaps(morning, (startMinute: 11 * 60, hours: 3)),
        isTrue,
      );
      expect(
        SlotRules.overlaps((startMinute: 8 * 60, hours: 6), morning),
        isTrue,
      );
    });
  });
}
