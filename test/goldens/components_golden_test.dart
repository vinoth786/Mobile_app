@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/theme/app_theme.dart';
import 'package:travluv/features/properties/data/models/property_dtos.dart';
import 'package:travluv/features/properties/presentation/widgets/property_card.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/count_stepper.dart';

import '../support/fixtures.dart';
import '../support/harness.dart';

void main() {
  for (final (name, theme, direction) in [
    ('light', AppTheme.light, TextDirection.ltr),
    ('dark', AppTheme.dark, TextDirection.ltr),
    ('rtl', AppTheme.light, TextDirection.rtl),
  ]) {
    testWidgets('components, $name', (tester) async {
      tester.view
        ..physicalSize = const Size(390, 900)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final env = await TestEnvironment.create();
      await tester.pumpWidget(
        env.host(
          theme: theme,
          direction: direction,
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                PropertyCard(
                  property: PropertySummaryDto.fromJson({
                    ...propertyJson(),
                    // Urbanist has no rupee sign. Phones fall back to a system
                    // font, which tests do not have.
                    'price_per_night': moneyJson(9500, 'USD'),
                  }).toEntity(),
                ),
                for (final style in AppButtonStyle.values)
                  AppButton(label: 'Reserve', style: style, onPressed: () {}),
                const AppButton(label: 'Reserve', onPressed: null),
                CountStepper(label: 'Rooms', value: 1, onChanged: (_) {}),
                const EmptyState(title: 'No stays found'),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('images/components_$name.png'),
      );
    });
  }
}
