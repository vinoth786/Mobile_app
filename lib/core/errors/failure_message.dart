import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/errors/failure_mapper.dart';

/// Localized copy for a failure. Raw server messages are never shown: they
/// are not translated and can reveal internals.
String failureMessage(AppLocalizations l10n, Object error) =>
    switch (mapToFailure(error)) {
      OfflineFailure() => l10n.errorOffline,
      TimeoutFailure() => l10n.errorTimeout,
      UnauthorizedFailure() => l10n.errorUnauthorized,
      ForbiddenFailure() => l10n.errorForbidden,
      NotFoundFailure() => l10n.errorNotFound,
      ConflictFailure() => l10n.errorConflict,
      ValidationFailure(code: 'invalid_credentials') =>
        l10n.errorInvalidCredentials,
      ValidationFailure() => l10n.errorValidation,
      PermissionDeniedFailure() => l10n.errorPermission,
      LocationDisabledFailure() => l10n.errorLocationDisabled,
      UnsupportedFileFailure() => l10n.errorUnsupportedFile,
      FileTooLargeFailure() => l10n.errorFileTooLarge,
      ServerFailure() ||
      CancelledFailure() ||
      UnexpectedFailure() => l10n.errorUnexpected,
    };
