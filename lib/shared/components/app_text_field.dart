import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.autofillHints,
    this.obscure = false,
    this.maxLines = 1,
    this.maxLength,
    this.onSubmitted,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscure;
  final int maxLines;
  final int? maxLength;
  final ValueChanged<String>? onSubmitted;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: widget.controller,
    validator: widget.validator,
    keyboardType: widget.keyboardType,
    textInputAction: widget.maxLines > 1
        ? TextInputAction.newline
        : widget.textInputAction,
    autofillHints: widget.autofillHints,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    obscureText: _hidden,
    enableSuggestions: !widget.obscure,
    autocorrect: !widget.obscure,
    maxLines: widget.maxLines,
    maxLength: widget.maxLength,
    onFieldSubmitted: widget.onSubmitted,
    decoration: InputDecoration(
      labelText: widget.label,
      suffixIcon: widget.obscure
          ? IconButton(
              tooltip: _hidden
                  ? context.l10n.showPassword
                  : context.l10n.hidePassword,
              icon: Icon(_hidden ? LucideIcons.eye : LucideIcons.eyeOff),
              onPressed: () => setState(() => _hidden = !_hidden),
            )
          : null,
    ),
  );
}
