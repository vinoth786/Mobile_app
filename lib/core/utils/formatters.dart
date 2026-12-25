import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/core/utils/time_zones.dart';
import 'package:travluv/shared/models/money.dart';

part 'formatters.g.dart';

/// Locale-aware formatting. The language decides how a value is written; the
/// currency and timezone come from the value itself.
class Formatters {
  const Formatters({required this.locale, required this.userTimezone});

  final String locale;
  final String userTimezone;

  String money(Money value) {
    final format = NumberFormat.simpleCurrency(
      locale: locale,
      name: value.currency,
    );
    final digits = format.maximumFractionDigits;
    var divisor = 1;
    for (var i = 0; i < digits; i++) {
      divisor *= 10;
    }
    final isWhole = value.minorUnits % divisor == 0;
    return (isWhole
            ? NumberFormat.simpleCurrency(
                locale: locale,
                name: value.currency,
                decimalDigits: 0,
              )
            : format)
        .format(value.minorUnits / divisor);
  }

  String number(num value) => NumberFormat.decimalPattern(locale).format(value);

  String rating(double value) => NumberFormat('0.0', locale).format(value);

  String date(DateTime date) => DateFormat.yMMMd(locale).format(date);

  String shortDate(DateTime date) => DateFormat.MMMEd(locale).format(date);

  String month(DateTime date) => DateFormat.yMMMM(locale).format(date);

  String time(DateTime instant, {String? zone}) =>
      DateFormat.jm(locale)
          .format(TimeZones.inZone(instant, zone ?? userTimezone));

  String dateTime(DateTime instant, {String? zone}) =>
      DateFormat.yMMMd(locale)
          .add_jm()
          .format(TimeZones.inZone(instant, zone ?? userTimezone));
}

@Riverpod(keepAlive: true)
Formatters formatters(Ref ref) => Formatters(
  locale: ref.watch(
    appSettingsControllerProvider.select((s) => s.effectiveLanguage),
  ),
  userTimezone: ref.watch(
    appSettingsControllerProvider.select((s) => s.timezone),
  ),
);
