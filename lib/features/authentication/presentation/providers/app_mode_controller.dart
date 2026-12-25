import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/analytics/analytics_service.dart';
import 'package:travluv/core/storage/preferences_store.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';

part 'app_mode_controller.g.dart';

enum AppMode { traveller, host }

/// Which side of the marketplace is shown. Host mode needs the host role, so
/// it ends on its own when the user signs out.
@Riverpod(keepAlive: true)
class AppModeController extends _$AppModeController {
  @override
  AppMode build() {
    final isHost = ref.watch(
      authControllerProvider.select(
        (state) => state.userOrNull?.isHost ?? false,
      ),
    );
    return isHost &&
            ref.watch(preferencesStoreProvider).getBool(PreferenceKey.hostMode)
        ? AppMode.host
        : AppMode.traveller;
  }

  Future<void> switchTo(AppMode mode) async {
    final auth = ref.read(authControllerProvider.notifier);
    final user = ref.read(currentUserProvider);
    if (mode == AppMode.host && !(user?.isHost ?? false)) {
      await auth.becomeHost();
    }
    await ref
        .read(preferencesStoreProvider)
        .setBool(PreferenceKey.hostMode, value: mode == AppMode.host);
    state = mode;
    ref.read(analyticsProvider).track(AnalyticsEvent.switchMode, {
      'mode': mode.name,
    });
  }
}
