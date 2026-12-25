import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/core/media/media_rules.dart';
import 'package:travluv/core/media/media_service.dart';
import 'package:travluv/core/media/upload_service.dart';
import 'package:travluv/core/utils/device_info.dart';
import 'package:travluv/features/authentication/presentation/providers/app_mode_controller.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_dialogs.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/app_image.dart';
import 'package:travluv/shared/widgets/responsive.dart';

/// Account tab, shared by traveller and host mode.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  Future<void> _changePhoto(WidgetRef ref) async {
    final media = ref.read(mediaServiceProvider);
    final uploads = ref.read(uploadServiceProvider);
    final auth = ref.read(authControllerProvider.notifier);
    final picked = await media.pickImage();
    if (picked == null) return;
    final photo = await media.compressImage(picked, maxSide: 512);
    final id = await uploads.upload(
      photo,
      kind: MediaKind.image,
      purpose: UploadPurpose.avatar,
    );
    await auth.updateProfile(avatarUploadId: id);
  }

  Future<void> _switchMode(
    BuildContext context,
    WidgetRef ref,
    AppMode target,
  ) async {
    final isHost = ref.read(currentUserProvider)?.isHost ?? false;
    final controller = ref.read(appModeControllerProvider.notifier);
    if (target == AppMode.host && !isHost) {
      final accepted = await showConfirmDialog(
        context,
        title: context.l10n.becomeHostTitle,
        message: context.l10n.becomeHostMessage,
        confirmLabel: context.l10n.becomeHost,
      );
      if (!accepted) return;
    }
    await controller.switchTo(target);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(currentUserProvider);
    final mode = ref.watch(appModeControllerProvider);
    final hostEnabled = ref.watch(
      appConfigProvider.select((config) => config.features.hostMode),
    );
    final version = ref.watch(packageInfoProvider).value;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.account)),
      body: ReadableBody(
        children: [
          if (user == null) ...[
            Text(l10n.guestTitle, style: context.text.headlineSmall),
            Text(l10n.guestMessage),
            AppButton(
              label: l10n.signIn,
              onPressed: () => context.push(AppRoutes.signIn),
            ),
          ] else ...[
            Row(
              spacing: 16,
              children: [
                SizedBox.square(
                  dimension: 72,
                  child: ClipOval(child: AppImage(user.avatarUrl)),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: context.text.titleLarge),
                      Text(user.email, style: context.text.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            AppButton(
              label: l10n.changePhoto,
              icon: LucideIcons.camera,
              style: AppButtonStyle.outlined,
              onPressed: () => _changePhoto(ref),
            ),
            if (hostEnabled)
              AppButton(
                label: mode == AppMode.host
                    ? l10n.switchToTraveller
                    : l10n.switchToHost,
                icon: LucideIcons.repeat,
                onPressed: () => _switchMode(
                  context,
                  ref,
                  mode == AppMode.host ? AppMode.traveller : AppMode.host,
                ),
              ),
            if (mode == AppMode.host)
              _Link(LucideIcons.star, l10n.reviews, AppRoutes.hostReviews),
            _Link(
              LucideIcons.bell,
              l10n.notifications,
              AppRoutes.notifications,
            ),
          ],
          _Link(LucideIcons.settings, l10n.settings, AppRoutes.settings),
          if (user != null)
            AppButton(
              label: l10n.signOut,
              style: AppButtonStyle.text,
              onPressed: ref.read(authControllerProvider.notifier).signOut,
            ),
          if (version != null)
            Text(
              l10n.version('${version.version} (${version.buildNumber})'),
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
        ],
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link(this.icon, this.label, this.route);

  final IconData icon;
  final String label;
  final String route;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon),
    title: Text(label),
    trailing: const Icon(LucideIcons.chevronRight),
    onTap: () => context.push(route),
  );
}
