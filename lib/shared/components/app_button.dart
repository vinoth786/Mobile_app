import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

enum AppButtonStyle { primary, accent, outlined, text }

/// Button for synchronous and asynchronous actions.
///
/// While a returned future is running the button is disabled and shows a
/// spinner, which blocks double submissions. A thrown failure is shown as a
/// localized message.
class AppButton extends StatefulWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.style = AppButtonStyle.primary,
    super.key,
  });

  final String label;
  final FutureOr<void> Function()? onPressed;
  final IconData? icon;
  final AppButtonStyle style;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _busy = false;

  Future<void> _press() async {
    final result = widget.onPressed!();
    if (result is! Future<void>) return;
    setState(() => _busy = true);
    try {
      await result;
    } on Exception catch (error) {
      if (mounted) context.showFailure(error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onPressed = widget.onPressed == null || _busy ? null : _press;
    final child = _busy
        ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              if (widget.icon != null) Icon(widget.icon, size: 20),
              Flexible(child: Text(widget.label, textAlign: TextAlign.center)),
            ],
          );
    return Semantics(
      label: _busy ? widget.label : null,
      child: switch (widget.style) {
        AppButtonStyle.primary => FilledButton(
          onPressed: onPressed,
          child: child,
        ),
        AppButtonStyle.accent => FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: context.colors.secondary,
            foregroundColor: context.colors.onSecondary,
          ),
          child: child,
        ),
        AppButtonStyle.outlined => OutlinedButton(
          onPressed: onPressed,
          child: child,
        ),
        AppButtonStyle.text => TextButton(onPressed: onPressed, child: child),
      },
    );
  }
}
