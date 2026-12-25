import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show Consumer;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/route_guard.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/router/shells.dart';
import 'package:travluv/core/analytics/firebase_initializer.dart';
import 'package:travluv/features/authentication/presentation/providers/app_mode_controller.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:travluv/features/authentication/presentation/screens/unlock_screen.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/presentation/screens/trip_details_screen.dart';
import 'package:travluv/features/bookings/presentation/screens/trips_screen.dart';
import 'package:travluv/features/checkout/presentation/screens/checkout_screen.dart';
import 'package:travluv/features/destinations/presentation/screens/destinations_screen.dart';
import 'package:travluv/features/experiences/presentation/screens/experience_grid_screen.dart';
import 'package:travluv/features/home/presentation/screens/home_screen.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/features/host/presentation/screens/host_bookings_screen.dart';
import 'package:travluv/features/host/presentation/screens/host_calendar_screen.dart';
import 'package:travluv/features/host/presentation/screens/host_dashboard_screen.dart';
import 'package:travluv/features/host/presentation/screens/host_earnings_screen.dart';
import 'package:travluv/features/host/presentation/screens/host_properties_screen.dart';
import 'package:travluv/features/host/presentation/screens/host_property_screen.dart';
import 'package:travluv/features/host/presentation/screens/host_slots_screen.dart';
import 'package:travluv/features/host/presentation/screens/photo_capture_screen.dart';
import 'package:travluv/features/host/presentation/screens/property_form_screen.dart';
import 'package:travluv/features/notifications/presentation/screens/inbox_screen.dart';
import 'package:travluv/features/onboarding/presentation/providers/onboarding_controller.dart';
import 'package:travluv/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/presentation/screens/payment_result_screen.dart';
import 'package:travluv/features/profile/presentation/screens/account_screen.dart';
import 'package:travluv/features/profile/presentation/screens/settings_screen.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/properties/presentation/screens/nearby_screen.dart';
import 'package:travluv/features/properties/presentation/screens/property_details_screen.dart';
import 'package:travluv/features/properties/presentation/screens/stays_screen.dart';
import 'package:travluv/features/reviews/presentation/screens/reviews_screen.dart';
import 'package:travluv/features/reviews/presentation/screens/write_review_screen.dart';
import 'package:travluv/features/search/presentation/screens/search_screen.dart';
import 'package:travluv/features/wishlist/presentation/screens/wishlist_screen.dart';
import 'package:travluv/shared/components/app_states.dart';

part 'app_router.g.dart';

/// Built once. State changes re-run the redirect through `refreshListenable`;
/// a new router would throw away the navigation stack.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final refresh = ValueNotifier(0);
  late final GoRouter router;

  String? guard(Uri uri) => resolveRedirect(
    uri: uri,
    auth: ref.read(authControllerProvider),
    mode: ref.read(appModeControllerProvider),
    onboardingDone: ref.read(onboardingControllerProvider),
  );

  void changed(Object? _, Object? _) {
    // go_router re-checks only the page at the bottom of the stack. A private
    // page that was pushed on top must not stay open after the session ends.
    final pages = router.routerDelegate.currentConfiguration;
    if (pages.isNotEmpty && router.state.uri != pages.uri) {
      final top = router.state.uri;
      final target = isSignInPage(top) ? null : guard(top);
      if (target != null) return router.go(target);
    }
    refresh.value++;
  }

  ref
    ..listen(authControllerProvider, changed)
    ..listen(appModeControllerProvider, changed)
    ..listen(onboardingControllerProvider, changed);

  router = GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    observers: [
      if (ref.watch(firebaseStatusProvider).analyticsReady)
        FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance),
    ],
    redirect: (context, state) => guard(state.uri),
    errorBuilder: (context, _) => const NotFoundScreen(),
    routes: [
      // Always redirected by the guard.
      GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
      _page(AppRoutes.onboarding, (_) => const OnboardingScreen()),
      _page(AppRoutes.unlock, (_) => const UnlockScreen()),
      _page(
        AppRoutes.signIn,
        (state) => SignInScreen(from: state.uri.queryParameters['from']),
      ),
      _page(
        AppRoutes.register,
        (state) => SignInScreen(
          register: true,
          from: state.uri.queryParameters['from'],
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => TravellerShell(shell: shell),
        branches: [
          _tab(AppRoutes.home, const HomeScreen()),
          _tab(AppRoutes.search, const SearchScreen()),
          _tab(AppRoutes.wishlist, const WishlistScreen()),
          _tab(AppRoutes.trips, const TripsScreen()),
          _tab(AppRoutes.account, const AccountScreen()),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => HostShell(shell: shell),
        branches: [
          _tab(AppRoutes.host, const HostDashboardScreen()),
          _tab(AppRoutes.hostBookings, const HostBookingsScreen()),
          _tab(AppRoutes.hostProperties, const HostPropertiesScreen()),
          _tab(AppRoutes.hostEarnings, const HostEarningsScreen()),
          _tab(AppRoutes.hostAccount, const AccountScreen()),
        ],
      ),
      _page(
        AppRoutes.stays,
        (state) => StaysScreen(
          filter: StayFilter.fromQuery(state.uri.queryParameters),
        ),
      ),
      _page(AppRoutes.destinations, (_) => const DestinationsScreen()),
      _page(AppRoutes.experiences, (_) => const ExperiencesScreen()),
      _page(AppRoutes.food, (_) => const FoodScreen()),
      _page(AppRoutes.nearby, (_) => const NearbyScreen()),
      _page(
        '${AppRoutes.properties}/:id',
        (state) => PropertyDetailsScreen(
          propertyId: state.pathParameters['id']!,
          filter: StayFilter.fromQuery(state.uri.queryParameters),
        ),
        routes: [
          _page(
            'reviews',
            (state) => ReviewsScreen(propertyId: state.pathParameters['id']),
          ),
        ],
      ),
      _page(AppRoutes.checkout, (state) {
        final draft = BookingDraft.tryParse(state.uri.queryParameters);
        return draft == null
            ? const NotFoundScreen()
            : CheckoutScreen(draft: draft);
      }),
      _page(
        '${AppRoutes.trips}/:id',
        (state) => TripDetailsScreen(bookingId: state.pathParameters['id']!),
        routes: [
          _page(
            'review',
            (state) =>
                WriteReviewScreen(bookingId: state.pathParameters['id']!),
          ),
          _page(
            'payment-result',
            (state) => PaymentResultScreen(
              bookingId: state.pathParameters['id']!,
              outcome:
                  PaymentOutcome.values
                      .asNameMap()[state.uri.queryParameters['outcome']] ??
                  PaymentOutcome.processing,
            ),
          ),
        ],
      ),
      _page(AppRoutes.notifications, (_) => const InboxScreen()),
      _page(AppRoutes.settings, (_) => const SettingsScreen()),
      _page(AppRoutes.hostReviews, (_) => const ReviewsScreen()),
      _page(AppRoutes.hostCamera, (_) => const PhotoCaptureScreen()),
      _page(AppRoutes.hostNewProperty, (_) => const PropertyFormScreen()),
      _page(
        '${AppRoutes.hostProperties}/:id',
        (state) => HostPropertyScreen(propertyId: state.pathParameters['id']!),
        routes: [
          _page(
            'edit',
            (state) => _EditProperty(propertyId: state.pathParameters['id']!),
          ),
        ],
      ),
      _page(
        '/host/rooms/:id/calendar',
        (state) => HostCalendarScreen(roomId: state.pathParameters['id']!),
      ),
      _page(
        '/host/rooms/:id/slots',
        (state) => HostSlotsScreen(roomId: state.pathParameters['id']!),
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
}

GoRoute _page(
  String path,
  Widget Function(GoRouterState state) build, {
  List<RouteBase> routes = const [],
}) => GoRoute(path: path, builder: (_, state) => build(state), routes: routes);

StatefulShellBranch _tab(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => screen)],
);

/// Loads the property first, so that the form also works from a cold start.
class _EditProperty extends StatelessWidget {
  const _EditProperty({required this.propertyId});

  final String propertyId;

  @override
  Widget build(BuildContext context) => Consumer(
    builder: (context, ref, _) {
      final items = ref.watch(hostPropertiesProvider);
      final property = items.value
          ?.where((item) => item.id == propertyId)
          .firstOrNull;
      if (property != null) return PropertyFormScreen(property: property);
      return items.isLoading
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : const NotFoundScreen();
    },
  );
}

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: EmptyState(
      title: context.l10n.errorNotFound,
      actionLabel: context.l10n.goHome,
      onAction: () => context.go('/'),
    ),
  );
}
