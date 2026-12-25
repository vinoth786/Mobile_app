import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/features/host/data/repositories/host_repository_impl.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/search/presentation/screens/search_screen.dart'
    show propertyTypeLabel;
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_text_field.dart';
import 'package:travluv/shared/widgets/responsive.dart';
import 'package:uuid/uuid.dart';

/// Registers a property, or edits [property].
class PropertyFormScreen extends ConsumerStatefulWidget {
  const PropertyFormScreen({this.property, super.key});

  final HostProperty? property;

  @override
  ConsumerState<PropertyFormScreen> createState() => _PropertyFormScreenState();
}

class _PropertyFormScreenState extends ConsumerState<PropertyFormScreen> {
  final _form = GlobalKey<FormState>();
  final _idempotencyKey = const Uuid().v4();
  late final _name = TextEditingController(text: widget.property?.name);
  late final _description = TextEditingController(
    text: widget.property?.description,
  );
  late final _address = TextEditingController(text: widget.property?.address);
  late final _city = TextEditingController(text: widget.property?.city);
  late final _country = TextEditingController(text: widget.property?.country);
  late PropertyType _type = widget.property?.type ?? PropertyType.homestay;

  @override
  void dispose() {
    for (final controller in [_name, _description, _address, _city, _country]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final repository = ref.read(hostRepositoryProvider);
    final input = PropertyInput(
      name: _name.text.trim(),
      type: _type,
      description: _description.text.trim(),
      address: _address.text.trim(),
      city: _city.text.trim(),
      country: _country.text.trim(),
    );
    final existing = widget.property;
    final saved = existing == null
        ? await repository.createProperty(
            input,
            idempotencyKey: _idempotencyKey,
          )
        : await repository.updateProperty(existing.id, input);
    if (!mounted) return;
    ref.invalidate(hostPropertiesProvider);
    if (existing == null) {
      // Continue with photos and rooms.
      context.pushReplacement(AppRoutes.hostProperty(saved.id));
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String? required(String? value) =>
        value!.trim().isEmpty ? l10n.fieldRequired : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.property == null ? l10n.addProperty : l10n.editProperty,
        ),
      ),
      body: Form(
        key: _form,
        child: ReadableBody(
          children: [
            AppTextField(
              label: l10n.propertyName,
              controller: _name,
              validator: required,
            ),
            DropdownButtonFormField<PropertyType>(
              initialValue: _type,
              decoration: InputDecoration(labelText: l10n.propertyType),
              items: [
                for (final type in PropertyType.values)
                  DropdownMenuItem(
                    value: type,
                    child: Text(propertyTypeLabel(l10n, type)),
                  ),
              ],
              onChanged: (value) => _type = value ?? _type,
            ),
            AppTextField(
              label: l10n.description,
              controller: _description,
              maxLines: 5,
              maxLength: 2000,
              validator: required,
            ),
            AppTextField(
              label: l10n.address,
              controller: _address,
              validator: required,
            ),
            AppTextField(
              label: l10n.city,
              controller: _city,
              validator: required,
            ),
            AppTextField(
              label: l10n.country,
              controller: _country,
              validator: required,
              textInputAction: TextInputAction.done,
            ),
            AppButton(label: l10n.save, onPressed: _save),
          ],
        ),
      ),
    );
  }
}
