import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/support/journeys.dart';

/// The same journey on a real device or emulator, with a fake backend:
/// `flutter test integration_test --flavor development`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('a guest books and pays an hourly stay', bookHourlyStay);
  testWidgets(
    'an expired session closes private pages',
    loseSessionOnPrivatePage,
  );
  testWidgets('sign-in returns to the page below', signInFromWishlistButton);
}
