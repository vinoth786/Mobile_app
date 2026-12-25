import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';

class StayPeriodText extends ConsumerWidget {
  const StayPeriodText({
    required this.stay,
    required this.timezone,
    this.style,
    super.key,
  });

  final StayPeriod stay;
  final String timezone;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatters = ref.watch(formattersProvider);
    return Text(switch (stay) {
      OvernightStay(:final checkIn, :final checkOut) =>
        '${formatters.shortDate(checkIn)} – ${formatters.shortDate(checkOut)}',
      HourlyStay(:final start, :final end) =>
        '${formatters.dateTime(start, zone: timezone)} – '
            '${formatters.time(end, zone: timezone)}',
    }, style: style);
  }
}
