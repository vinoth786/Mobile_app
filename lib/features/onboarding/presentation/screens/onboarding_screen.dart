import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/features/onboarding/presentation/providers/onboarding_controller.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/fade_in.dart';
import 'package:travluv/shared/widgets/responsive.dart';

/// One screen: language first, because everything after it depends on that.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(
      appSettingsControllerProvider.select((s) => s.effectiveLanguage),
    );
    final settings = ref.read(appSettingsControllerProvider.notifier);
    return Scaffold(
      body: ReadableBody(
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: SvgPicture.asset(
              'assets/images/logo.svg',
              height: 72,
              semanticsLabel: context.l10n.appName,
            ),
          ),
          FadeIn(
            child: Text(
              context.l10n.onboardingTitle,
              style: context.text.displaySmall,
            ),
          ),
          Text(context.l10n.onboardingMessage, style: context.text.bodyLarge),
          Text(context.l10n.language, style: context.text.titleMedium),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in SupportedRegions.languages.entries)
                ChoiceChip(
                  label: Text(entry.value),
                  selected: entry.key == language,
                  onSelected: (_) => settings.setLanguage(entry.key),
                ),
            ],
          ),
          AppButton(
            label: context.l10n.getStarted,
            onPressed: ref.read(onboardingControllerProvider.notifier).complete,
          ),
        ],
      ),
    );
  }
}
