import 'package:intl/intl.dart';
import 'package:travluv/shared/models/money.dart';

/// Parses an amount typed by a host, such as `1250.50`, without going through
/// floating point. Returns `null` for anything that is not a valid price.
Money? parseMoney(String input, String currency) {
  final digits = NumberFormat.simpleCurrency(name: currency)
      .maximumFractionDigits;
  final match = RegExp(r'^(\d{1,9})(?:\.(\d+))?$').firstMatch(input.trim());
  if (match == null) return null;
  final fraction = match[2] ?? '';
  if (fraction.length > digits) return null;
  final minor = int.parse('${match[1]}${fraction.padRight(digits, '0')}');
  return minor > 0 ? Money(minorUnits: minor, currency: currency) : null;
}
