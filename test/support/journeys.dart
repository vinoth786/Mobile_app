import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/router/app_router.dart';
import 'package:travluv/core/security/session_events.dart';
import 'package:travluv/core/storage/preferences_store.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/features/hourly_stays/presentation/widgets/hourly_slot_picker.dart';
import 'package:travluv/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/domain/payment_gateway.dart';
import 'package:travluv/features/wishlist/presentation/widgets/wishlist_button.dart';

import 'fake_api.dart';
import 'fixtures.dart';
import 'harness.dart';

class _PayingGateway implements PaymentGateway {
  const _PayingGateway();

  @override
  String get id => 'razorpay';

  @override
  Future<GatewayResult> pay(Payment payment) async =>
      const GatewayResult.submitted({'signature': 's'});
}

/// The most important path: a new guest finds a stay, picks an hourly slot,
/// signs in on the way to checkout, and pays. Shared by the widget test and
/// the on-device test.
Future<void> bookHourlyStay(WidgetTester tester) async {
  final env = await TestEnvironment.create(
    overrides: [
      paymentGatewaysProvider.overrideWithValue(const [_PayingGateway()]),
    ],
  );
  final start = DateTime.now().add(const Duration(days: 1));
  env.api
    ..on('GET', '/v1/categories', (_) => ok(<Object>[]))
    ..on('GET', '/v1/destinations', (_) => ok(<Object>[]))
    ..on('GET', '/v1/wishlist', (_) => ok(<Object>[]))
    ..on('GET', '/v1/properties/featured', (_) => ok([propertyJson()]))
    ..on('GET', '/v1/properties/p1', (_) => ok(propertyDetailsJson()))
    ..on('GET', '/v1/properties/p1/rooms', (_) => ok(<Object>[]))
    ..on(
      'GET',
      '/v1/properties/p1/hourly-slots',
      (_) => ok({
        'slots': [slotJson(start: start)],
      }),
    )
    ..on('POST', '/v1/auth/login', (_) => ok(sessionJson()))
    ..on('POST', '/v1/quotes', (_) => ok(quoteJson()))
    ..on('POST', '/v1/bookings', (_) => ok(bookingJson()))
    ..on('POST', '/v1/bookings/b1/payments', (_) => ok(paymentJson()))
    ..on(
      'POST',
      '/v1/payments/pay-1/confirm',
      (_) => ok(paymentJson('succeeded')),
    )
    ..on(
      'GET',
      '/v1/bookings/b1',
      (_) => ok(bookingJson(status: 'confirmed', paymentStatus: 'succeeded')),
    );

  // Pages build their content lazily, so scroll until the target exists.
  Future<void> tap(Finder finder) async {
    final page = find.byType(Scrollable).hitTestable().first;
    for (var i = 0; i < 20 && finder.evaluate().isEmpty; i++) {
      await tester.drag(page, const Offset(0, -250));
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  await tester.pumpWidget(env.app);
  await tester.pumpAndSettle();
  await tap(find.text('Get started'));

  await tap(find.text('Sea View House'));
  await tap(find.text('Hourly'));
  await tap(
    find.descendant(
      of: find.byType(HourlySlotPicker),
      matching: find.byType(ListTile),
    ),
  );
  await tap(find.text('Reserve'));

  expect(find.text('Email'), findsOneWidget, reason: 'guests must sign in');
  await tester.enterText(find.byType(TextFormField).first, 'asha@example.com');
  await tester.enterText(find.byType(TextFormField).last, 'correct horse');
  await tap(find.widgetWithText(FilledButton, 'Sign in'));

  expect(
    find.text('Confirm and pay'),
    findsOneWidget,
    reason: 'back to checkout',
  );
  await tap(find.text('Pay ₹1,344'));

  expect(find.text('Payment successful'), findsOneWidget);
  expect(env.api.sent('POST', '/v1/bookings'), hasLength(1));
  expect(env.api.sent('POST', '/v1/bookings/b1/payments'), hasLength(1));
}

/// A session that ends while a private page is open on top of others.
Future<void> loseSessionOnPrivatePage(WidgetTester tester) async {
  final env = await TestEnvironment.create();
  env.api
    ..on('POST', '/v1/auth/login', (_) => ok(sessionJson()))
    ..on('GET', '/v1/me', (_) => ok(userJson()))
    ..on('GET', '/v1/bookings/b1', (_) => ok(bookingJson()));
  await env.container
      .read(preferencesStoreProvider)
      .setBool(PreferenceKey.onboardingDone, value: true);
  env.storage.values.addAll({
    'session.tokens': jsonEncode(tokensJson()),
    'session.user': jsonEncode(userJson()),
  });
  await env.container.read(authControllerProvider.notifier).restore();

  await tester.pumpWidget(env.app);
  await tester.pumpAndSettle();
  unawaited(env.container.read(appRouterProvider).push('/trips/b1'));
  await tester.pumpAndSettle();
  expect(find.text('Sea View House'), findsOneWidget);

  env.container.read(sessionEventsProvider).notifyExpired();
  await tester.pumpAndSettle();
  expect(find.text('Sea View House'), findsNothing);
  expect(find.text('Email'), findsOneWidget);

  // Signing in again leads back to the same trip.
  await tester.enterText(find.byType(TextFormField).first, 'a@b.c');
  await tester.enterText(find.byType(TextFormField).last, 'secret');
  await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
  await tester.pumpAndSettle();
  expect(find.text('Sea View House'), findsOneWidget);
}

/// Saving a stay as a guest returns to the same page after sign-in.
Future<void> signInFromWishlistButton(WidgetTester tester) async {
  final env = await TestEnvironment.create();
  env.api
    ..on('POST', '/v1/auth/login', (_) => ok(sessionJson()))
    ..on('GET', '/v1/wishlist', (_) => ok(<Object>[]))
    ..on('GET', '/v1/properties/p1/rooms', (_) => ok(<Object>[]))
    ..on('GET', '/v1/properties/p1', (_) => ok(propertyDetailsJson()));
  await env.container
      .read(preferencesStoreProvider)
      .setBool(PreferenceKey.onboardingDone, value: true);
  await tester.pumpWidget(env.app);
  await tester.pumpAndSettle();
  env.container.read(appRouterProvider).go('/properties/p1');
  await tester.pumpAndSettle();
  await tester.tap(find.byType(WishlistButton));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextFormField).first, 'a@b.c');
  await tester.enterText(find.byType(TextFormField).last, 'secret');
  await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
  await tester.pumpAndSettle();
  expect(find.text('Sea View House'), findsOneWidget);
  expect(find.text('Email'), findsNothing);
}
