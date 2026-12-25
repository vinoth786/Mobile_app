import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/core/utils/time_zones.dart';
import 'package:travluv/shared/models/money.dart';
import 'package:travluv/shared/models/money_input.dart';

void main() {
  setUpAll(initializeDateFormatting);

  const english = Formatters(locale: 'en', userTimezone: 'Asia/Kolkata');

  test('money follows the currency, not the language', () {
    expect(
      english.money(const Money(minorUnits: 450000, currency: 'INR')),
      '₹4,500',
    );
    expect(
      english.money(const Money(minorUnits: 1999, currency: 'USD')),
      r'$19.99',
    );
    // The yen has no minor unit.
    expect(
      english.money(const Money(minorUnits: 1200, currency: 'JPY')),
      '¥1,200',
    );
  });

  test('typed prices are parsed without floating point', () {
    expect(parseMoney('1250.5', 'INR')?.minorUnits, 125050);
    expect(parseMoney(' 19.99 ', 'USD')?.minorUnits, 1999);
    expect(parseMoney('1200', 'JPY')?.minorUnits, 1200);
    for (final invalid in ['', '0', '-5', '1.234', '1,200', 'abc', '1e5']) {
      expect(parseMoney(invalid, 'INR'), isNull, reason: invalid);
    }
    expect(parseMoney('12.5', 'JPY'), isNull);
  });

  test('stay times use the zone of the property', () {
    final instant = DateTime.utc(2030, 3, 10, 8, 30);
    expect(english.time(instant, zone: 'Asia/Kolkata'), contains('2:00'));
    expect(english.time(instant, zone: 'Asia/Tokyo'), contains('5:30'));
  });

  test('"today" is the calendar date at the property', () {
    final now = DateTime.utc(2030, 3, 10, 20);
    expect(TimeZones.today('Asia/Tokyo', now: now), DateTime.utc(2030, 3, 11));
    expect(
      TimeZones.today('America/New_York', now: now),
      DateTime.utc(2030, 3, 10),
    );
  });

  test('calendar dates and instants survive a round trip', () {
    const date = DateOnlyConverter();
    expect(date.toJson(date.fromJson('2030-03-01')), '2030-03-01');
    const instant = UtcDateTimeConverter();
    expect(
      instant.fromJson('2030-03-10T14:00:00+05:30'),
      DateTime.utc(2030, 3, 10, 8, 30),
    );
  });
}
