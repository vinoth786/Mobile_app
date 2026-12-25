import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/utils/time_zones.dart';
import 'package:travluv/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:travluv/features/hourly_stays/domain/entities/hourly_slot.dart';
import 'package:travluv/features/hourly_stays/presentation/widgets/hourly_slot_picker.dart';
import 'package:travluv/features/properties/data/models/property_dtos.dart';
import 'package:travluv/features/properties/presentation/widgets/property_card.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/count_stepper.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/harness.dart';

void main() {
  late TestEnvironment env;
  setUp(() async => env = await TestEnvironment.create());

  testWidgets('a running button ignores taps and then reports errors', (
    tester,
  ) async {
    final work = Completer<void>();
    var calls = 0;
    await tester.pumpWidget(
      env.host(
        AppButton(
          label: 'Pay',
          onPressed: () {
            calls++;
            return work.future;
          },
        ),
      ),
    );
    await tester.tap(find.byType(AppButton));
    await tester.pump();
    await tester.tap(find.byType(AppButton), warnIfMissed: false);
    expect(calls, 1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    work.completeError(const AppFailure.offline());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.textContaining('You are offline'), findsOneWidget);
    expect(find.text('Pay'), findsOneWidget);
  });

  testWidgets('the stepper stops at its limits', (tester) async {
    var value = 1;
    await tester.pumpWidget(
      env.host(
        StatefulBuilder(
          builder: (context, setState) => CountStepper(
            label: 'Rooms',
            value: value,
            max: 2,
            onChanged: (next) => setState(() => value = next),
          ),
        ),
      ),
    );
    Finder button(int index) => find.byType(IconButton).at(index);
    expect(tester.widget<IconButton>(button(0)).onPressed, isNull);
    await tester.tap(button(1));
    await tester.pump();
    expect(value, 2);
    expect(tester.widget<IconButton>(button(1)).onPressed, isNull);
  });

  testWidgets('an error offers a retry in the chosen language', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      env.host(
        ErrorState(error: const AppFailure.timeout(), onRetry: () => retries++),
        locale: const Locale('hi'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('taking too long'), findsNothing);
    await tester.tap(find.byType(OutlinedButton));
    expect(retries, 1);
  });

  testWidgets('sign-in validates before it calls the server', (tester) async {
    await tester.pumpWidget(env.host(const SignInScreen()));
    await tester.enterText(find.byType(TextFormField).first, 'not-an-email');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pump();
    expect(env.api.requests, isEmpty);
    expect(find.text('This field is required'), findsAny);
    // The password is never readable by default.
    expect(
      tester.widget<EditableText>(find.byType(EditableText).last).obscureText,
      isTrue,
    );
  });

  testWidgets('only slots that can be booked are offered', (tester) async {
    final now = DateTime.now();
    env.api.on(
      'GET',
      '/v1/properties/p1/hourly-slots',
      (_) => ok({
        'slots': [
          slotJson(id: 'past', start: now.subtract(const Duration(hours: 1))),
          slotJson(
            id: 'full',
            start: now.add(const Duration(days: 1)),
            available: 1,
          ),
          slotJson(id: 'free', start: now.add(const Duration(days: 1))),
        ],
        'booking_window_days': 14,
      }),
    );
    HourlySlot? selected;
    await tester.pumpWidget(
      env.host(
        SingleChildScrollView(
          child: HourlySlotPicker(
            propertyId: 'p1',
            timezone: 'Asia/Kolkata',
            date: TimeZones.today('Asia/Kolkata'),
            hours: 3,
            rooms: 2,
            selected: null,
            onDateChanged: (_) {},
            onHoursChanged: (_) {},
            onSelected: (slot) => selected = slot,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceChip), findsNWidgets(4));
    expect(find.byType(ListTile), findsOneWidget);
    await tester.tap(find.byType(ListTile));
    expect(selected?.id, 'free');
  });

  for (final (name, locale, direction) in [
    ('Tamil', const Locale('ta'), TextDirection.ltr),
    ('Malayalam', const Locale('ml'), TextDirection.ltr),
    ('right-to-left', const Locale('en'), TextDirection.rtl),
  ]) {
    testWidgets('$name with large text fits a small phone', (tester) async {
      tester.view
        ..physicalSize = const Size(320, 640)
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(
        env.host(
          SingleChildScrollView(
            child: Column(
              children: [
                PropertyCard(
                  property: PropertySummaryDto.fromJson(propertyJson())
                      .toEntity(),
                ),
                CountStepper(label: 'Rooms', value: 1, onChanged: (_) {}),
                AppButton(label: 'Continue to payment', onPressed: () {}),
              ],
            ),
          ),
          locale: locale,
          direction: direction,
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      // An overflow is reported as an exception and fails the test.
      expect(tester.takeException(), isNull);
      expect(find.text('Sea View House'), findsOneWidget);
    });
  }

  testWidgets('controls are labelled and large enough to tap', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      env.host(CountStepper(label: 'Rooms', value: 2, onChanged: (_) {})),
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    semantics.dispose();
  });

  testWidgets('every button style has enough contrast', (tester) async {
    await tester.pumpWidget(
      env.host(
        Column(
          children: [
            for (final style in AppButtonStyle.values)
              AppButton(label: style.name, style: style, onPressed: () {}),
          ],
        ),
      ),
    );
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
