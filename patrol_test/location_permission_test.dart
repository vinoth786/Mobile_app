import 'package:material_ui/material_ui.dart';
import 'package:patrol/patrol.dart';
import 'package:travluv/core/storage/preferences_store.dart';

import '../test/support/fake_api.dart';
import '../test/support/harness.dart';

/// Needs the system permission dialog, which only Patrol can control:
/// `patrol test --flavor development`.
void main() {
  patrolTest('refusing location shows an explanation, not a dead end', (
    $,
  ) async {
    final env = await TestEnvironment.create();
    env.api
      ..on('GET', '/v1/categories', (_) => ok(<Object>[]))
      ..on('GET', '/v1/destinations', (_) => ok(<Object>[]))
      ..on('GET', '/v1/properties/featured', (_) => ok(<Object>[]));
    await env.container
        .read(preferencesStoreProvider)
        .setBool(PreferenceKey.onboardingDone, value: true);
    await $.pumpWidgetAndSettle(env.app);

    await $(IconButton).first.tap();
    await $.platform.mobile.denyPermission();
    await $('TravLuv needs your permission for this.').waitUntilVisible();
  });
}
