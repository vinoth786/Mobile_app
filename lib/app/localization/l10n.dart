import 'package:flutter/widgets.dart';
import 'package:travluv/app/localization/generated/app_localizations.dart';

export 'package:travluv/app/localization/generated/app_localizations.dart';

extension LocalizedContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
