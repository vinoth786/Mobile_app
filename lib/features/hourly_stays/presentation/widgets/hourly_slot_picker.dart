import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/core/utils/time_zones.dart';
import 'package:travluv/features/hourly_stays/data/hourly_stay_repository.dart';
import 'package:travluv/features/hourly_stays/domain/entities/hourly_slot.dart';
import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/date_field.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class HourlyDurationSelector extends StatelessWidget {
  const HourlyDurationSelector({
    required this.hours,
    required this.onChanged,
    super.key,
  });

  final int hours;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.sm,
    runSpacing: AppSpacing.sm,
    children: [
      for (final option in HourlyStayPolicy.durations)
        ChoiceChip(
          label: Text(context.l10n.hoursCount(option)),
          selected: option == hours,
          onSelected: (_) => onChanged(option),
        ),
    ],
  );
}

/// Date, duration and slot selection for one property. All times are in the
/// zone of the property.
class HourlySlotPicker extends ConsumerWidget {
  const HourlySlotPicker({
    required this.propertyId,
    required this.timezone,
    required this.date,
    required this.hours,
    required this.rooms,
    required this.selected,
    required this.onDateChanged,
    required this.onHoursChanged,
    required this.onSelected,
    super.key,
  });

  final String propertyId;
  final String timezone;
  final DateTime date;
  final int hours;
  final int rooms;
  final HourlySlot? selected;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<int> onHoursChanged;
  final ValueChanged<HourlySlot> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = hourlyAvailabilityProvider((
      propertyId: propertyId,
      date: date,
      hours: hours,
    ));
    final availability = ref.watch(provider);
    final formatters = ref.watch(formattersProvider);
    final today = TimeZones.today(timezone);
    final windowDays =
        availability.value?.windowDays ?? HourlyStayPolicy.defaultWindowDays;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        DateField(
          label: context.l10n.date,
          value: date,
          first: today,
          last: today.add(Duration(days: windowDays)),
          onChanged: onDateChanged,
        ),
        HourlyDurationSelector(hours: hours, onChanged: onHoursChanged),
        AsyncView(
          value: availability,
          onRetry: () => ref.invalidate(provider),
          builder: (data) {
            final now = DateTime.now();
            final slots = [
              for (final slot in data.slots)
                if (slot.canBook(now: now, rooms: rooms)) slot,
            ];
            if (slots.isEmpty) {
              return EmptyState(title: context.l10n.noSlots);
            }
            return Column(
              children: [
                for (final slot in slots)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    selected: slot.id == selected?.id,
                    leading: Icon(
                      slot.id == selected?.id
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                    ),
                    title: Text(
                      '${formatters.time(slot.start, zone: timezone)} – '
                      '${formatters.time(slot.end, zone: timezone)}',
                    ),
                    subtitle: Text(
                      '${slot.roomName} · '
                      '${context.l10n.roomsLeft(slot.available)}',
                    ),
                    trailing: Text(
                      formatters.money(slot.price),
                      style: context.text.titleSmall,
                    ),
                    onTap: () => onSelected(slot),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
