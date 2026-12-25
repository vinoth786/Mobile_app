import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/analytics/firebase_initializer.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/utils/device_info.dart';

part 'push_service.g.dart';

const _channel = AndroidNotificationChannel(
  'bookings',
  'Bookings',
  importance: Importance.high,
);

/// Handles data-only messages while the app is not running. Messages with a
/// `notification` block are displayed by the operating system.
@pragma('vm:entry-point')
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  if (message.notification != null) return;
  await Firebase.initializeApp();
  final plugin = FlutterLocalNotificationsPlugin();
  await _initializePlugin(plugin);
  await _show(plugin, message);
}

Future<void> _initializePlugin(
  FlutterLocalNotificationsPlugin plugin, {
  void Function(NotificationResponse response)? onTap,
}) => plugin.initialize(
  settings: const InitializationSettings(
    android: AndroidInitializationSettings('ic_notification'),
    // The permission is requested later, in context, through FCM.
    iOS: DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    ),
  ),
  onDidReceiveNotificationResponse: onTap,
);

Future<void> _show(
  FlutterLocalNotificationsPlugin plugin,
  RemoteMessage message,
) async {
  final title = message.notification?.title ?? message.data['title'] as String?;
  final body = message.notification?.body ?? message.data['body'] as String?;
  if (title == null && body == null) return;
  await plugin.show(
    id: message.messageId.hashCode & 0x7fffffff,
    title: title,
    body: body,
    payload: message.data['link'] as String?,
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        _channel.id,
        _channel.name,
        importance: _channel.importance,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    ),
  );
}

/// Push messages. Does nothing while Firebase is not configured.
///
/// Uses FCM registration tokens. Their replacement, installation IDs, is
/// opt-in and turns tokens off, so switching has to be agreed with the backend.
class PushService {
  PushService({
    required this._api,
    required this._logger,
    required this._deviceLabel,
    required this.enabled,
  });

  final ApiClient _api;
  final AppLogger _logger;
  final Future<String> Function() _deviceLabel;
  final bool enabled;

  final _local = FlutterLocalNotificationsPlugin();
  final _links = StreamController<String>.broadcast();
  final _subscriptions = <StreamSubscription<Object?>>[];
  bool _signedIn = false;

  /// Links of tapped notifications. They are untrusted input: the router
  /// validates them like any deep link.
  Stream<String> get links => _links.stream;

  Future<void> start() async {
    if (!enabled) return;
    try {
      await _initializePlugin(
        _local,
        onTap: (response) => _emit(response.payload),
      );
      await _local
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(_channel);

      final messaging = FirebaseMessaging.instance;
      _subscriptions.addAll([
        FirebaseMessaging.onMessage.listen(
          (message) => unawaited(_show(_local, message)),
        ),
        FirebaseMessaging.onMessageOpenedApp.listen(
          (message) => _emit(message.data['link'] as String?),
        ),
        // ignore: deprecated_member_use
        messaging.onTokenRefresh.listen((token) => unawaited(_register(token))),
      ]);
      // The notification that launched the app, from FCM or shown locally.
      final initial = await messaging.getInitialMessage();
      final launch = await _local.getNotificationAppLaunchDetails();
      _emit(
        initial?.data['link'] as String? ??
            (launch?.didNotificationLaunchApp ?? false
                ? launch?.notificationResponse?.payload
                : null),
      );
    } on Object catch (error, stackTrace) {
      _logger.error('push.start_failed', error: error, stackTrace: stackTrace);
    }
  }

  /// Asks for permission. Call it from a user action only.
  Future<bool> enable() async {
    if (!enabled) return false;
    final settings = await FirebaseMessaging.instance.requestPermission();
    if (!_isAllowed(settings)) return false;
    await _syncToken();
    return true;
  }

  /// Links the device to the account after sign-in. Never prompts.
  Future<void> onSignedIn() async {
    _signedIn = true;
    if (!enabled) return;
    final settings = await FirebaseMessaging.instance.getNotificationSettings();
    if (_isAllowed(settings)) await _syncToken();
  }

  /// Invalidates the token, so that the next user of this phone does not get
  /// messages meant for the previous one. Works without a session.
  Future<void> onSignedOut() async {
    _signedIn = false;
    if (!enabled) return;
    try {
      // ignore: deprecated_member_use
      await FirebaseMessaging.instance.deleteToken();
    } on Object catch (error) {
      _logger.warning('push.delete_failed', {'error': '$error'});
    }
  }

  Future<void> dispose() async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    await _links.close();
  }

  bool _isAllowed(NotificationSettings settings) =>
      settings.authorizationStatus == AuthorizationStatus.authorized ||
      settings.authorizationStatus == AuthorizationStatus.provisional;

  Future<void> _syncToken() async {
    try {
      // ignore: deprecated_member_use
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) await _register(token);
    } on Object catch (error) {
      _logger.warning('push.token_failed', {'error': '$error'});
    }
  }

  Future<void> _register(String token) async {
    if (!_signedIn) return;
    try {
      await _api.command(
        'PUT',
        ApiEndpoints.devices,
        body: {
          'push_token': token,
          'platform': Platform.operatingSystem,
          'label': await _deviceLabel(),
        },
      );
    } on Object catch (error) {
      // Repeated at the next start or token refresh.
      _logger.warning('push.register_failed', {'error': '$error'});
    }
  }

  void _emit(String? link) {
    if (link != null && link.isNotEmpty) _links.add(link);
  }
}

@Riverpod(keepAlive: true)
PushService pushService(Ref ref) {
  final service = PushService(
    api: ref.watch(apiClientProvider),
    logger: ref.watch(appLoggerProvider),
    deviceLabel: () => ref.read(deviceLabelProvider.future),
    enabled: ref.watch(firebaseStatusProvider).ready,
  );
  ref.onDispose(service.dispose);
  return service;
}
