import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/constants/app_constants.dart';

/// Search input that reports a query only after typing pauses.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    required this.hint,
    required this.onChanged,
    this.onSubmitted,
    this.initialValue = '',
    super.key,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final ValueChanged<String>? onSubmitted;
  final String initialValue;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  late final _controller = TextEditingController(text: widget.initialValue);
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _emit(String value, {bool now = false}) {
    _debounce?.cancel();
    if (now) return widget.onChanged(value.trim());
    _debounce = Timer(
      AppConstants.searchDebounce,
      () => widget.onChanged(value.trim()),
    );
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    textInputAction: TextInputAction.search,
    onChanged: _emit,
    onSubmitted: (value) {
      _emit(value, now: true);
      if (value.trim().isNotEmpty) widget.onSubmitted?.call(value.trim());
    },
    decoration: InputDecoration(
      hintText: widget.hint,
      prefixIcon: const Icon(LucideIcons.search),
      suffixIcon: ValueListenableBuilder(
        valueListenable: _controller,
        builder: (context, value, _) => value.text.isEmpty
            ? const SizedBox.shrink()
            : IconButton(
                tooltip: context.l10n.clear,
                icon: const Icon(LucideIcons.x),
                onPressed: () {
                  _controller.clear();
                  _emit('', now: true);
                },
              ),
      ),
    ),
  );
}
