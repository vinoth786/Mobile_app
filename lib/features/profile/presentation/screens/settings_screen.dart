import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/notifications/push_service.dart';
import 'package:travluv/core/permissions/permission_service.dart';
import 'package:travluv/core/security/biometric_service.dart';
import 'package:travluv/core/storage/preferences_store.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/shared/components/app_dialogs.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _choose<T>(
    BuildContext context, {
    required String title,
    required Map<T, String> options,
    required T selected,
    required Future<void> Function(T value) onSelected,
  }) async {
    final value = await showOptionSheet(
      context,
      title: title,
      options: options,
      selected: selected,
    );
    if (value != null) await onSelected(value);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(appSettingsControllerProvider);
    final controller = ref.read(appSettingsControllerProvider.notifier);
    final themes = {
      ThemeMode.system: l10n.themeSystem,
      ThemeMode.light: l10n.themeLight,
      ThemeMode.dark: l10n.themeDark,
    };
    Map<String, String> plain(List<String> values) => {
      for (final value in values) value: value,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ReadableBody(
        children: [
          _Setting(
            icon: LucideIcons.languages,
            label: l10n.language,
            value: SupportedRegions.languages[settings.effectiveLanguage]!,
            onTap: () => _choose(
              context,
              title: l10n.language,
              options: SupportedRegions.languages,
              selected: settings.effectiveLanguage,
              onSelected: controller.setLanguage,
            ),
          ),
          _Setting(
            icon: LucideIcons.coins,
            label: l10n.currency,
            value: settings.currency,
            onTap: () => _choose(
              context,
              title: l10n.currency,
              options: plain(SupportedRegions.currencies),
              selected: settings.currency,
              onSelected: controller.setCurrency,
            ),
          ),
          _Setting(
            icon: LucideIcons.globe,
            label: l10n.country,
            value: settings.country,
            onTap: () => _choose(
              context,
              title: l10n.country,
              options: plain(SupportedRegions.countries),
              selected: settings.country,
              onSelected: controller.setCountry,
            ),
          ),
          _Setting(
            icon: LucideIcons.clock,
            label: l10n.timezone,
            value: settings.timezone,
            onTap: () => _choose(
              context,
              title: l10n.timezone,
              options: plain(SupportedRegions.timezones),
              selected: settings.timezone,
              onSelected: controller.setTimezone,
            ),
          ),
          _Setting(
            icon: LucideIcons.sunMoon,
            label: l10n.theme,
            value: themes[settings.themeMode]!,
            onTap: () => _choose(
              context,
              title: l10n.theme,
              options: themes,
              selected: settings.themeMode,
              onSelected: controller.setThemeMode,
            ),
          ),
          if (ref.watch(pushServiceProvider.select((push) => push.enabled)))
            _Setting(
              icon: LucideIcons.bell,
              label: l10n.notifications,
              value: l10n.notifyMe,
              onTap: () async {
                // After a denial only the system settings can change it.
                if (!await ref.read(pushServiceProvider).enable()) {
                  await ref.read(permissionServiceProvider).openSettings();
                }
              },
            ),
          if (ref.watch(currentUserIdProvider) != null)
            const _BiometricSwitch(),
        ],
      ),
    );
  }
}

class _Setting extends StatelessWidget {
  const _Setting({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon),
    title: Text(label),
    subtitle: Text(value),
    trailing: const Icon(LucideIcons.chevronRight),
    onTap: onTap,
  );
}

class _BiometricSwitch extends ConsumerStatefulWidget {
  const _BiometricSwitch();

  @override
  ConsumerState<_BiometricSwitch> createState() => _BiometricSwitchState();
}

class _BiometricSwitchState extends ConsumerState<_BiometricSwitch> {
  late bool _enabled = ref
      .read(preferencesStoreProvider)
      .getBool(PreferenceKey.biometricLock);
  bool _available = false;

  @override
  void initState() {
    super.initState();
    _check().ignore();
  }

  Future<void> _check() async {
    final available = await ref.read(biometricServiceProvider).isAvailable();
    if (mounted) setState(() => _available = available);
  }

  Future<void> _change({required bool value}) async {
    final preferences = ref.read(preferencesStoreProvider);
    // Confirming both ways keeps a borrowed, unlocked phone from turning the
    // lock off.
    final confirmed = await ref
        .read(biometricServiceProvider)
        .authenticate(context.l10n.unlockTitle);
    if (!confirmed) return;
    await preferences.setBool(PreferenceKey.biometricLock, value: value);
    if (mounted) setState(() => _enabled = value);
  }

  @override
  Widget build(BuildContext context) => _available
      ? SwitchListTile(
          contentPadding: EdgeInsets.zero,
          secondary: const Icon(LucideIcons.fingerprintPattern),
          title: Text(context.l10n.biometricLock),
          subtitle: Text(context.l10n.biometricLockMessage),
          value: _enabled,
          onChanged: (value) => _change(value: value),
        )
      : const SizedBox.shrink();
}
