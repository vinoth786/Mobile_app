import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/app_settings.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/app_router.dart';
import 'package:travluv/app/router/deep_links.dart';
import 'package:travluv/app/theme/app_theme.dart';
import 'package:travluv/core/notifications/push_service.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';

class TravLuvApp extends ConsumerStatefulWidget {
  const TravLuvApp({super.key});

  @override
  ConsumerState<TravLuvApp> createState() => _TravLuvAppState();
}

class _TravLuvAppState extends ConsumerState<TravLuvApp> {
  @override
  void initState() {
    super.initState();
    ref
      ..listenManual(deepLinkListenerProvider, (_, _) {})
      ..listenManual(currentUserIdProvider, (previous, next) {
        final push = ref.read(pushServiceProvider);
        if (next != null) {
          push.onSignedIn().ignore();
        } else if (previous != null) {
          push.onSignedOut().ignore();
        }
      }, fireImmediately: true);
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    onGenerateTitle: (context) => context.l10n.appName,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: ref.watch(
      appSettingsControllerProvider.select((s) => s.themeMode),
    ),
    locale: ref.watch(appSettingsControllerProvider.select((s) => s.locale)),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    routerConfig: ref.watch(appRouterProvider),
  );
}
