import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/core/utils/formatters.dart';

DateTime _utcDate(DateTime date) =>
    DateTime.utc(date.year, date.month, date.day);

/// The picker works with local dates; the app keeps calendar dates in UTC so
/// that daylight saving cannot move them to another day.
DateTime _localDate(DateTime date) => DateTime(date.year, date.month, date.day);

class DateField extends ConsumerWidget {
  const DateField({
    required this.label,
    required this.value,
    required this.first,
    required this.last,
    required this.onChanged,
    super.key,
  });

  final String label;
  final DateTime value;
  final DateTime first;
  final DateTime last;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) => _PickerField(
    label: label,
    text: ref.watch(formattersProvider).shortDate(value),
    onTap: () async {
      final initial = value.isBefore(first)
          ? first
          : (value.isAfter(last) ? last : value);
      final picked = await showDatePicker(
        context: context,
        initialDate: _localDate(initial),
        firstDate: _localDate(first),
        lastDate: _localDate(last),
      );
      if (picked != null) onChanged(_utcDate(picked));
    },
  );
}

class DateRangeField extends ConsumerWidget {
  const DateRangeField({
    required this.label,
    required this.start,
    required this.end,
    required this.first,
    required this.last,
    required this.onChanged,
    super.key,
  });

  final String label;
  final DateTime start;
  final DateTime end;
  final DateTime first;
  final DateTime last;
  final void Function(DateTime start, DateTime end) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatters = ref.watch(formattersProvider);
    return _PickerField(
      label: label,
      text: '${formatters.shortDate(start)} – ${formatters.shortDate(end)}',
      onTap: () async {
        final picked = await showDateRangePicker(
          context: context,
          initialDateRange: DateTimeRange(
            start: _localDate(start),
            end: _localDate(end),
          ),
          firstDate: _localDate(first),
          lastDate: _localDate(last),
        );
        if (picked == null) return;
        final from = _utcDate(picked.start);
        final to = _utcDate(picked.end);
        // Tapping one day twice means a single night.
        onChanged(
          from,
          to.isAfter(from) ? to : from.add(const Duration(days: 1)),
        );
      },
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.text,
    required this.onTap,
  });

  final String label;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(LucideIcons.calendar),
        ),
        child: Text(text),
      ),
    ),
  );
}
