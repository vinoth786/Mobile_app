import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/network/network_status.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(isOnlineProvider).value ?? true;
    if (online) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: ColoredBox(
        color: context.colors.tertiaryContainer,
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Text(
              context.l10n.offlineBanner,
              textAlign: TextAlign.center,
              style: context.text.labelMedium?.copyWith(
                color: context.colors.onTertiaryContainer,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
