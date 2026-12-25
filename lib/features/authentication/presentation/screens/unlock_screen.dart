import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class UnlockScreen extends ConsumerWidget {
  const UnlockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authControllerProvider.notifier);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              Icon(
                LucideIcons.lockKeyhole,
                size: 48,
                color: context.colors.primary,
              ),
              Text(
                context.l10n.unlockTitle,
                style: context.text.headlineSmall,
                textAlign: TextAlign.center,
              ),
              AppButton(
                label: context.l10n.unlock,
                onPressed: () => auth.unlock(context.l10n.unlockTitle),
              ),
              AppButton(
                label: context.l10n.signOut,
                style: AppButtonStyle.text,
                onPressed: auth.signOut,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
