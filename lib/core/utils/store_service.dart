import 'dart:io' show Platform;

import 'package:in_app_review/in_app_review.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/storage/preferences_store.dart';

part 'store_service.g.dart';

/// Store prompts. Both are best effort: they do nothing when the app was not
/// installed from a store.
class StoreService {
  const StoreService(this._logger, this._preferences);

  static const _staysBeforeReview = 2;

  final AppLogger _logger;
  final PreferencesStore _preferences;

  /// Asks for a rating after a good moment, once the user knows the app.
  Future<void> onPositiveReviewSubmitted() async {
    final count = _preferences.getInt(PreferenceKey.completedStays) + 1;
    await _preferences.setInt(PreferenceKey.completedStays, count);
    if (count != _staysBeforeReview) return;
    try {
      final review = InAppReview.instance;
      if (await review.isAvailable()) await review.requestReview();
    } on Object catch (error) {
      _logger.warning('store.review_failed', {'error': '$error'});
    }
  }

  /// Android only. Downloads an update in the background and installs it at
  /// the next cold start, because installing restarts the app and must not
  /// interrupt a checkout.
  Future<void> checkForUpdate() async {
    if (!Platform.isAndroid) return;
    try {
      final info = await InAppUpdate.checkForUpdate();
      if (info.installStatus == InstallStatus.downloaded) {
        await InAppUpdate.completeFlexibleUpdate();
      } else if (info.updateAvailability ==
              UpdateAvailability.updateAvailable &&
          info.flexibleUpdateAllowed) {
        await InAppUpdate.startFlexibleUpdate();
      }
    } on Object catch (error) {
      _logger.info('store.update_unavailable', {'error': '$error'});
    }
  }
}

@Riverpod(keepAlive: true)
StoreService storeService(Ref ref) => StoreService(
  ref.watch(appLoggerProvider),
  ref.watch(preferencesStoreProvider),
);
