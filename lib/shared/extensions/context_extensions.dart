import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/errors/failure_message.dart';

extension ThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
}

extension MessengerContext on BuildContext {
  void showMessage(String message) => ScaffoldMessenger.of(this)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  void showFailure(Object error) {
    if (error is CancelledFailure) return;
    showMessage(failureMessage(l10n, error));
  }
}
