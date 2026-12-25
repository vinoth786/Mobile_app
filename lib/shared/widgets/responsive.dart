import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/theme/app_tokens.dart';

/// Scrollable page body, centred and capped at a readable width.
class ReadableBody extends StatelessWidget {
  const ReadableBody({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppBreakpoints.readable),
        child: ListView.separated(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(AppSpacing.lg),
          itemCount: children.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.lg),
          itemBuilder: (_, index) => children[index],
        ),
      ),
    ),
  );
}

extension ResponsiveContext on BuildContext {
  bool get isTablet =>
      MediaQuery.sizeOf(this).shortestSide >= AppBreakpoints.tablet;
}
