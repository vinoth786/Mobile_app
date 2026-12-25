import 'package:travluv/app/router/routes.dart';
import 'package:travluv/features/authentication/domain/entities/auth_state.dart';
import 'package:travluv/features/authentication/presentation/providers/app_mode_controller.dart';

const _accountOnly = [
  AppRoutes.checkout,
  AppRoutes.trips,
  AppRoutes.wishlist,
  AppRoutes.notifications,
];

const _travellerTabs = {
  AppRoutes.home,
  AppRoutes.search,
  AppRoutes.wishlist,
  AppRoutes.trips,
  AppRoutes.account,
};

bool _isUnder(String path, String root) =>
    path == root || path.startsWith('$root/');

/// These pages close themselves after a successful sign-in.
bool isSignInPage(Uri uri) =>
    uri.path == AppRoutes.signIn || uri.path == AppRoutes.register;

/// Accepts only locations inside the app, so that a crafted link cannot send
/// the user somewhere else after sign-in.
String? safeReturnPath(String? from) {
  if (from == null) return null;
  final uri = Uri.tryParse(from);
  if (uri == null || uri.hasScheme || uri.hasAuthority) return null;
  if (!uri.path.startsWith('/')) return null;
  const entries = {AppRoutes.signIn, AppRoutes.register, AppRoutes.unlock};
  return entries.contains(uri.path) ? null : from;
}

/// Decides where a navigation really goes; `null` lets it through. Pure, so
/// every rule can be tested without widgets.
///
/// This controls what the app shows. Access to data is enforced by the
/// backend on every request.
String? resolveRedirect({
  required Uri uri,
  required AuthState auth,
  required AppMode mode,
  required bool onboardingDone,
}) {
  final path = uri.path;
  final from = safeReturnPath(uri.queryParameters['from']);
  final start = mode == AppMode.host ? AppRoutes.host : AppRoutes.home;

  String gate(String gatePath) => Uri(
    path: gatePath,
    queryParameters: path == '/'
        ? null
        : {'from': from ?? safeReturnPath(uri.toString()) ?? start},
  ).toString();

  if (auth is LockedState) {
    return path == AppRoutes.unlock ? null : gate(AppRoutes.unlock);
  }
  if (path == AppRoutes.unlock) return from ?? start;

  if (!onboardingDone) {
    return path == AppRoutes.onboarding ? null : gate(AppRoutes.onboarding);
  }
  if (path == AppRoutes.onboarding) return from ?? start;

  final user = auth.userOrNull;
  if (isSignInPage(uri)) {
    return user == null ? null : from ?? start;
  }

  final isHostArea = _isUnder(path, AppRoutes.host);
  final needsAccount =
      isHostArea || _accountOnly.any((root) => _isUnder(path, root));
  if (user == null && needsAccount) return AppRoutes.signInFrom(uri.toString());

  if (isHostArea && mode != AppMode.host) return AppRoutes.account;
  // The traveller tabs are not part of the host shell. Other pages, such as
  // a public listing, stay reachable for hosts.
  if (mode == AppMode.host && _travellerTabs.contains(path)) {
    return path == AppRoutes.account ? AppRoutes.hostAccount : AppRoutes.host;
  }
  return path == '/' ? start : null;
}
