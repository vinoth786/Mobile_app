import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/analytics/firebase_initializer.dart';

part 'analytics_service.g.dart';

/// The complete list of tracked events. Parameters are limited to ids and
/// enums: no names, emails, free-text queries or locations.
enum AnalyticsEvent {
  search('search_stays'),
  viewProperty('view_property'),
  addToWishlist('add_to_wishlist'),
  beginCheckout('begin_checkout'),
  bookingCreated('booking_created'),
  paymentFinished('payment_finished'),
  switchMode('switch_mode');

  const AnalyticsEvent(this.key);

  final String key;
}

abstract interface class AnalyticsService {
  void track(AnalyticsEvent event, [Map<String, Object> parameters = const {}]);
}

class FirebaseAnalyticsService implements AnalyticsService {
  const FirebaseAnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;

  @override
  void track(
    AnalyticsEvent event, [
    Map<String, Object> parameters = const {},
  ]) {
    // Fire and forget: analytics must never delay or fail a user action.
    _analytics.logEvent(name: event.key, parameters: parameters).ignore();
  }
}

class DisabledAnalyticsService implements AnalyticsService {
  const DisabledAnalyticsService();

  @override
  void track(
    AnalyticsEvent event, [
    Map<String, Object> parameters = const {},
  ]) {}
}

@Riverpod(keepAlive: true)
AnalyticsService analytics(Ref ref) =>
    ref.watch(firebaseStatusProvider).analyticsReady
    ? FirebaseAnalyticsService(FirebaseAnalytics.instance)
    : const DisabledAnalyticsService();
