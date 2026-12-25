import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class CountStepper extends StatelessWidget {
  const CountStepper({
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 20,
    super.key,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(label, style: context.text.titleSmall)),
      IconButton.outlined(
        tooltip: context.l10n.decrease(label),
        icon: const Icon(LucideIcons.minus),
        onPressed: value > min ? () => onChanged(value - 1) : null,
      ),
      SizedBox(
        width: 48,
        child: Semantics(
          liveRegion: true,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: context.text.titleMedium,
          ),
        ),
      ),
      IconButton.outlined(
        tooltip: context.l10n.increase(label),
        icon: const Icon(LucideIcons.plus),
        onPressed: value < max ? () => onChanged(value + 1) : null,
      ),
    ],
  );
}
