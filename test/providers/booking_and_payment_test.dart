import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/checkout/presentation/providers/checkout_controller.dart';
import 'package:travluv/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/domain/payment_gateway.dart';
import 'package:travluv/features/payments/domain/repositories/payment_repository.dart';
import 'package:travluv/features/payments/domain/usecases/pay_for_booking.dart';
import 'package:travluv/features/payments/presentation/providers/payment_controller.dart';
import 'package:travluv/shared/models/money.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/harness.dart';

class _MockRepository extends Mock implements PaymentRepository {}

class _FakeGateway implements PaymentGateway {
  GatewayResult result = const GatewayResult.submitted({'signature': 's'});
  int opened = 0;

  @override
  String get id => 'razorpay';

  @override
  Future<GatewayResult> pay(Payment payment) async {
    opened++;
    return result;
  }
}

Payment _payment(PaymentStatus status) => Payment(
  id: 'pay-1',
  bookingId: 'b1',
  status: status,
  provider: 'razorpay',
  providerOrderId: 'order-1',
  publicKey: 'key',
  amount: const Money(minorUnits: 100, currency: 'INR'),
);

void main() {
  group('creating a booking', () {
    late TestEnvironment env;
    final draft = BookingDraft(
      propertyId: 'p1',
      roomId: 'r1',
      rooms: 2,
      stay: StayPeriod.hourly(
        slotId: 's1',
        start: DateTime.utc(2030, 3, 10, 8, 30),
        end: DateTime.utc(2030, 3, 10, 11, 30),
      ),
    );

    setUp(() async {
      env = await TestEnvironment.create();
      env.container.listen(checkoutControllerProvider(draft), (_, _) {});
      env.api.on(
        'POST',
        '/v1/quotes',
        (_) => ok(quoteJson('q${env.api.sent('POST', '/v1/quotes').length}')),
      );
    });

    Future<Quote> quote() {
      env.container.invalidate(checkoutQuoteProvider(draft));
      return env.container.read(checkoutQuoteProvider(draft).future);
    }

    CheckoutController controller() =>
        env.container.read(checkoutControllerProvider(draft).notifier);

    List<Object?> keys() => [
      for (final request in env.api.sent('POST', '/v1/bookings'))
        request.headers['Idempotency-Key'],
    ];

    test('sends the chosen slot, rooms and quote', () async {
      env.api.on('POST', '/v1/bookings', (_) => ok(bookingJson()));
      await controller().reserve(await quote());
      final body = env.api.sent('POST', '/v1/bookings').single.data as Map;
      expect(body, containsPair('slot_id', 's1'));
      expect(body, containsPair('rooms', 2));
      expect(body, containsPair('quote_id', 'q1'));
      expect(body.keys, isNot(contains('total')));
    });

    test('a retry after a lost answer reuses the key', () async {
      final offer = await quote();
      env.api.on('POST', '/v1/bookings', goOffline);
      await expectLater(
        controller().reserve(offer),
        throwsA(isA<OfflineFailure>()),
      );
      env.api.on('POST', '/v1/bookings', (_) => ok(bookingJson()));
      await controller().reserve(offer);
      expect(keys(), hasLength(2));
      expect(keys().toSet(), hasLength(1));
      expect(keys().first, isNotNull);
    });

    test('an existing booking is not created again', () async {
      env.api.on('POST', '/v1/bookings', (_) => ok(bookingJson()));
      final offer = await quote();
      final first = await controller().reserve(offer);
      expect(await controller().reserve(offer), first);
      expect(keys(), hasLength(1));
    });

    test(
      'a taken slot is a conflict, and a new quote gets a new key',
      () async {
        env.api.on('POST', '/v1/bookings', (_) => failure(409, 'slot_taken'));
        for (var i = 0; i < 2; i++) {
          await expectLater(
            controller().reserve(await quote()),
            throwsA(const AppFailure.conflict(code: 'slot_taken')),
          );
        }
        expect(keys().toSet(), hasLength(2));
      },
    );
  });

  group('paying', () {
    late _MockRepository repository;
    late _FakeGateway gateway;
    late PayForBooking pay;

    setUp(() {
      repository = _MockRepository();
      gateway = _FakeGateway();
      pay = PayForBooking(
        repository: repository,
        gateways: [gateway],
        pollDelays: const [Duration.zero, Duration.zero],
      );
      when(
        () => repository.start(
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer((_) async => _payment(PaymentStatus.pending));
    });

    void confirmWith(PaymentStatus status) =>
        when(() => repository.confirm(any(), any()))
            .thenAnswer((_) async => _payment(status));
    void statusIs(PaymentStatus status) =>
        when(() => repository.byId(any()))
            .thenAnswer((_) async => _payment(status));

    Future<PaymentOutcome> run() => pay('b1', idempotencyKey: 'k');

    test('is paid only when the backend says so', () async {
      confirmWith(PaymentStatus.succeeded);
      expect(await run(), PaymentOutcome.paid);
    });

    test('a client success without backend proof is only processing', () async {
      confirmWith(PaymentStatus.processing);
      statusIs(PaymentStatus.processing);
      expect(await run(), PaymentOutcome.processing);
      verify(() => repository.byId('pay-1')).called(2);
    });

    test('waits for the webhook', () async {
      confirmWith(PaymentStatus.processing);
      statusIs(PaymentStatus.succeeded);
      expect(await run(), PaymentOutcome.paid);
    });

    test('a lost connection never invites the user to pay twice', () async {
      when(() => repository.confirm(any(), any()))
          .thenThrow(const AppFailure.timeout());
      expect(await run(), PaymentOutcome.processing);
    });

    test('a closed sheet may still have been paid', () async {
      gateway.result = const GatewayResult.cancelled();
      statusIs(PaymentStatus.pending);
      expect(await run(), PaymentOutcome.cancelled);
      statusIs(PaymentStatus.succeeded);
      expect(await run(), PaymentOutcome.paid);
      when(() => repository.byId(any())).thenThrow(const AppFailure.offline());
      expect(await run(), PaymentOutcome.processing);
    });

    test('a settled payment does not open the checkout again', () async {
      when(
        () => repository.start(
          any(),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).thenAnswer((_) async => _payment(PaymentStatus.succeeded));
      expect(await run(), PaymentOutcome.paid);
      expect(gateway.opened, 0);
    });

    test('a failed attempt gets a new key, an open one keeps it', () async {
      final env = await TestEnvironment.create(
        overrides: [payForBookingProvider.overrideWithValue(pay)],
      );
      final provider = paymentControllerProvider('b1');
      env.container.listen(provider, (_, _) {});
      final first = env.container.read(provider);

      confirmWith(PaymentStatus.processing);
      statusIs(PaymentStatus.processing);
      await env.container.read(provider.notifier).pay();
      expect(env.container.read(provider), first);

      confirmWith(PaymentStatus.failed);
      await env.container.read(provider.notifier).pay();
      expect(env.container.read(provider), isNot(first));
    });
  });
}
