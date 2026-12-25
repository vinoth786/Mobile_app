import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/router/app_router.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/notifications/push_service.dart';

part 'deep_links.g.dart';

const _scheme = 'travluv';

/// Pages that may be opened from outside. Everything else, such as checkout,
/// has to be reached through the app.
const _linkable = [
  AppRoutes.properties,
  AppRoutes.stays,
  AppRoutes.destinations,
  AppRoutes.experiences,
  AppRoutes.food,
  AppRoutes.trips,
  AppRoutes.wishlist,
  AppRoutes.notifications,
  AppRoutes.hostBookings,
];

/// Turns an external link into an app location, or `null` when it is not
/// ours. Accepts `https://<webHost>/...`, `travluv:///...` and bare paths from
/// push messages.
String? parseDeepLink(String? link, {required String webHost}) {
  final uri = link == null ? null : Uri.tryParse(link);
  if (uri == null) return null;
  final trusted = switch (uri.scheme) {
    'https' => uri.host == webHost,
    _scheme => uri.host.isEmpty,
    '' => !uri.hasAuthority && uri.path.startsWith('/'),
    _ => false,
  };
  // normalizePath resolves "..", so a path cannot escape the allow-list.
  final path = uri.normalizePath().path;
  if (!trusted ||
      !_linkable.any((root) => path == root || path.startsWith('$root/'))) {
    return null;
  }
  return Uri(path: path, query: uri.hasQuery ? uri.query : null).toString();
}

/// Sends universal links, app links and notification taps to the router. The
/// route guard still applies to them.
@Riverpod(keepAlive: true)
class DeepLinkListener extends _$DeepLinkListener {
  @override
  void build() {
    final subscriptions = [
      AppLinks().uriLinkStream.listen(
        (uri) => _open(uri.toString()),
        onError: (Object error) => ref.read(appLoggerProvider).warning(
          'deep_link.failed',
          {'error': '$error'},
        ),
      ),
      ref.watch(pushServiceProvider).links.listen(_open),
    ];
    ref.onDispose(() {
      for (final subscription in subscriptions) {
        unawaited(subscription.cancel());
      }
    });
  }

  void _open(String link) {
    final location = parseDeepLink(
      link,
      webHost: ref.read(appConfigProvider).webHost,
    );
    if (location == null) {
      ref.read(appLoggerProvider).warning('deep_link.rejected');
      return;
    }
    ref.read(appRouterProvider).go(location);
  }
}
