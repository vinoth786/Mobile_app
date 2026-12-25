import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/theme/app_tokens.dart';

/// Short entrance for the hero element of a screen. Not for list items: they
/// would animate again on every scroll.
class FadeIn extends StatelessWidget {
  const FadeIn({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? child
      : child
            .animate()
            .fadeIn(duration: AppDurations.normal)
            .slideY(begin: 0.04, end: 0, curve: Curves.easeOutCubic);
}
