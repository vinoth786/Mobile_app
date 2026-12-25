import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/host/data/repositories/host_repository_impl.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/host/domain/slot_rules.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';
import 'package:travluv/features/hourly_stays/presentation/widgets/hourly_slot_picker.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_dialogs.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/app_text_field.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/models/money_input.dart';
import 'package:uuid/uuid.dart';

/// Daily time slots a room is offered for.
class HostSlotsScreen extends ConsumerWidget {
  const HostSlotsScreen({required this.roomId, super.key});

  final String roomId;

  Future<void> _save(WidgetRef ref, List<HostSlot> slots) async {
    final repository = ref.read(hostRepositoryProvider);
    await repository.saveSlots(roomId, slots);
    ref.invalidate(hostSlotsProvider(roomId));
  }

  Future<void> _guarded(BuildContext context, Future<void> action) async {
    try {
      await action;
    } on Exception catch (error) {
      if (context.mounted) context.showFailure(error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formatters = ref.watch(formattersProvider);
    final provider = hostSlotsProvider(roomId);
    String time(int minute) =>
        TimeOfDay(hour: minute ~/ 60 % 24, minute: minute % 60).format(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.hourlySlots)),
      body: AsyncView(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        builder: (slots) => ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            if (slots.isEmpty) EmptyState(title: l10n.noSlots),
            for (final slot in slots)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${time(slot.startMinute)} – '
                  '${time(slot.startMinute + slot.hours * 60)}',
                ),
                subtitle: Text(formatters.money(slot.price)),
                secondary: IconButton(
                  tooltip: l10n.delete,
                  icon: const Icon(LucideIcons.trash2),
                  onPressed: () => _guarded(
                    context,
                    _save(ref, [
                      for (final other in slots)
                        if (other.id != slot.id) other,
                    ]),
                  ),
                ),
                value: slot.active,
                onChanged: (active) => _guarded(
                  context,
                  _save(ref, [
                    for (final other in slots)
                      other.id == slot.id
                          ? slot.copyWith(active: active)
                          : other,
                  ]),
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: l10n.addSlot,
              icon: LucideIcons.plus,
              onPressed: () => showAppSheet<void>(
                context,
                title: l10n.addSlot,
                builder: (_) => _SlotForm(
                  existing: slots,
                  onSave: (slot) => _save(ref, [...slots, slot]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlotForm extends ConsumerStatefulWidget {
  const _SlotForm({required this.existing, required this.onSave});

  final List<HostSlot> existing;
  final Future<void> Function(HostSlot slot) onSave;

  @override
  ConsumerState<_SlotForm> createState() => _SlotFormState();
}

class _SlotFormState extends ConsumerState<_SlotForm> {
  final _price = TextEditingController();
  TimeOfDay _start = const TimeOfDay(hour: 10, minute: 0);
  int _hours = HourlyStayPolicy.minHours;
  String? _error;

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  Future<void> _save(String currency) async {
    final l10n = context.l10n;
    final minute = _start.hour * 60 + _start.minute;
    final candidate = (startMinute: minute, hours: _hours);
    final price = parseMoney(_price.text, currency);
    final error = price == null
        ? l10n.priceInvalid
        : !SlotRules.isValid(startMinute: minute, hours: _hours)
        ? l10n.slotInvalid
        : widget.existing.any(
            (slot) => SlotRules.overlaps(candidate, (
              startMinute: slot.startMinute,
              hours: slot.hours,
            )),
          )
        ? l10n.slotOverlap
        : null;
    setState(() => _error = error);
    if (error != null) return;
    await widget.onSave(
      HostSlot(
        id: const Uuid().v4(),
        startMinute: minute,
        hours: _hours,
        price: price!,
        active: true,
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currency = ref.watch(
      appSettingsControllerProvider.select((s) => s.currency),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        AppButton(
          label: '${l10n.startTime}: ${_start.format(context)}',
          icon: LucideIcons.clock,
          style: AppButtonStyle.outlined,
          onPressed: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: _start,
            );
            if (picked != null) setState(() => _start = picked);
          },
        ),
        HourlyDurationSelector(
          hours: _hours,
          onChanged: (value) => setState(() => _hours = value),
        ),
        AppTextField(
          label: l10n.slotPriceIn(currency),
          controller: _price,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        if (_error != null)
          Text(_error!, style: TextStyle(color: context.colors.error)),
        AppButton(label: l10n.save, onPressed: () => _save(currency)),
      ],
    );
  }
}
