import 'package:flutter_test/flutter_test.dart';

import '../support/journeys.dart';

void main() {
  testWidgets('a guest books and pays an hourly stay', bookHourlyStay);
  testWidgets(
    'an expired session closes private pages',
    loseSessionOnPrivatePage,
  );
  testWidgets('sign-in returns to the page below', signInFromWishlistButton);
}
