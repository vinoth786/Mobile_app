import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/host/data/repositories/host_repository_impl.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_text_field.dart';
import 'package:travluv/shared/components/count_stepper.dart';
import 'package:travluv/shared/models/money_input.dart';
import 'package:uuid/uuid.dart';

class RoomForm extends ConsumerStatefulWidget {
  const RoomForm({required this.propertyId, super.key});

  final String propertyId;

  @override
  ConsumerState<RoomForm> createState() => _RoomFormState();
}

class _RoomFormState extends ConsumerState<RoomForm> {
  final _form = GlobalKey<FormState>();
  final _idempotencyKey = const Uuid().v4();
  final _name = TextEditingController();
  final _price = TextEditingController();
  int _guests = 2;
  int _units = 1;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _save(String currency) async {
    if (!_form.currentState!.validate()) return;
    await ref
        .read(hostRepositoryProvider)
        .addRoom(
          widget.propertyId,
          name: _name.text.trim(),
          maxGuests: _guests,
          units: _units,
          pricePerNight: parseMoney(_price.text, currency)!,
          idempotencyKey: _idempotencyKey,
        );
    if (!mounted) return;
    ref.invalidate(hostRoomsProvider(widget.propertyId));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currency = ref.watch(
      appSettingsControllerProvider.select((s) => s.currency),
    );
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppTextField(
            label: l10n.roomName,
            controller: _name,
            validator: (value) =>
                value!.trim().isEmpty ? l10n.fieldRequired : null,
          ),
          AppTextField(
            label: l10n.nightlyPriceIn(currency),
            controller: _price,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (value) =>
                parseMoney(value!, currency) == null ? l10n.priceInvalid : null,
          ),
          CountStepper(
            label: l10n.guests,
            value: _guests,
            onChanged: (value) => setState(() => _guests = value),
          ),
          CountStepper(
            label: l10n.rooms,
            value: _units,
            max: 500,
            onChanged: (value) => setState(() => _units = value),
          ),
          AppButton(label: l10n.save, onPressed: () => _save(currency)),
        ],
      ),
    );
  }
}
