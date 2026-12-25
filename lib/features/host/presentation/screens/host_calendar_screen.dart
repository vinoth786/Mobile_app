import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/host/data/repositories/host_repository_impl.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_dialogs.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/app_text_field.dart';
import 'package:travluv/shared/components/count_stepper.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/models/money_input.dart';

/// Availability and price per date for one room type.
class HostCalendarScreen extends ConsumerStatefulWidget {
  const HostCalendarScreen({required this.roomId, super.key});

  final String roomId;

  @override
  ConsumerState<HostCalendarScreen> createState() => _HostCalendarScreenState();
}

class _HostCalendarScreenState extends ConsumerState<HostCalendarScreen> {
  static DateTime get _thisMonth {
    final now = DateTime.now();
    return DateTime.utc(now.year, now.month);
  }

  DateTime _month = _thisMonth;

  void _move(int months) =>
      setState(() => _month = DateTime.utc(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formatters = ref.watch(formattersProvider);
    final provider = hostCalendarProvider(widget.roomId, _month);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.calendar)),
      body: Column(
        children: [
          Row(
            children: [
              IconButton(
                tooltip: l10n.previousMonth,
                icon: const BackButtonIcon(),
                onPressed: _month.isAfter(_thisMonth) ? () => _move(-1) : null,
              ),
              Expanded(
                child: Text(
                  formatters.month(_month),
                  textAlign: TextAlign.center,
                  style: context.text.titleMedium,
                ),
              ),
              IconButton(
                tooltip: l10n.nextMonth,
                icon: Icon(
                  Directionality.of(context) == TextDirection.ltr
                      ? LucideIcons.arrowRight
                      : LucideIcons.arrowLeft,
                ),
                onPressed: () => _move(1),
              ),
            ],
          ),
          Expanded(
            child: AsyncView(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              builder: (days) => ListView.builder(
                itemCount: days.length,
                itemBuilder: (context, index) {
                  final day = days[index];
                  return ListTile(
                    title: Text(formatters.shortDate(day.date)),
                    subtitle: Text(
                      day.closed
                          ? l10n.closed
                          : '${l10n.roomsLeft(day.available)} · '
                                '${l10n.bookedCount(day.booked)}',
                    ),
                    trailing: Text(formatters.money(day.price)),
                    onTap: () => showAppSheet<void>(
                      context,
                      title: formatters.date(day.date),
                      builder: (_) => _DayForm(
                        roomId: widget.roomId,
                        day: day,
                        onSaved: () => ref.invalidate(provider),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayForm extends ConsumerStatefulWidget {
  const _DayForm({
    required this.roomId,
    required this.day,
    required this.onSaved,
  });

  final String roomId;
  final CalendarDay day;
  final VoidCallback onSaved;

  @override
  ConsumerState<_DayForm> createState() => _DayFormState();
}

class _DayFormState extends ConsumerState<_DayForm> {
  final _form = GlobalKey<FormState>();
  final _price = TextEditingController();
  late int _available = widget.day.available;
  late bool _closed = widget.day.closed;

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final day = widget.day;
    await ref
        .read(hostRepositoryProvider)
        .updateDay(
          widget.roomId,
          day.date,
          available: _available,
          price: parseMoney(_price.text, day.price.currency) ?? day.price,
          closed: _closed,
        );
    widget.onSaved();
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currency = widget.day.price.currency;
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.closed),
            value: _closed,
            onChanged: (value) => setState(() => _closed = value),
          ),
          CountStepper(
            label: l10n.rooms,
            value: _available,
            min: 0,
            max: 500,
            onChanged: (value) => setState(() => _available = value),
          ),
          Text(
            l10n.currentPrice(
              ref.watch(formattersProvider).money(widget.day.price),
            ),
          ),
          AppTextField(
            label: l10n.nightlyPriceIn(currency),
            controller: _price,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            // Empty keeps the current price.
            validator: (value) =>
                value!.isNotEmpty && parseMoney(value, currency) == null
                ? l10n.priceInvalid
                : null,
          ),
          AppButton(label: l10n.save, onPressed: _save),
        ],
      ),
    );
  }
}
