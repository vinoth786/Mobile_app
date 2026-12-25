import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/storage/preferences_store.dart';

part 'onboarding_controller.g.dart';

/// Whether the introduction was completed.
@Riverpod(keepAlive: true)
class OnboardingController extends _$OnboardingController {
  @override
  bool build() =>
      ref.watch(preferencesStoreProvider).getBool(PreferenceKey.onboardingDone);

  Future<void> complete() {
    state = true;
    return ref
        .read(preferencesStoreProvider)
        .setBool(PreferenceKey.onboardingDone, value: true);
  }
}
