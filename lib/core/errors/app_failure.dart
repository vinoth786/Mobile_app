import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_failure.freezed.dart';

/// Every error that crosses the data layer boundary is one of these.
///
/// Repositories throw an [AppFailure]; Riverpod surfaces it as `AsyncError`,
/// and the UI turns it into localized copy with `failureMessage`.
@freezed
sealed class AppFailure with _$AppFailure implements Exception {
  /// No route to the server.
  const factory AppFailure.offline() = OfflineFailure;
  const factory AppFailure.timeout() = TimeoutFailure;

  /// The caller cancelled the request, usually by leaving the screen.
  const factory AppFailure.cancelled() = CancelledFailure;
  const factory AppFailure.unauthorized() = UnauthorizedFailure;
  const factory AppFailure.forbidden() = ForbiddenFailure;
  const factory AppFailure.notFound() = NotFoundFailure;

  /// The server state changed, for example a slot was sold meanwhile.
  const factory AppFailure.conflict({String? code}) = ConflictFailure;
  const factory AppFailure.validation({
    String? code,
    @Default(<String, String>{}) Map<String, String> fields,
  }) = ValidationFailure;
  const factory AppFailure.server({int? status, String? requestId}) =
      ServerFailure;
  const factory AppFailure.permissionDenied({@Default(false) bool permanent}) =
      PermissionDeniedFailure;
  const factory AppFailure.locationDisabled() = LocationDisabledFailure;
  const factory AppFailure.unsupportedFile() = UnsupportedFileFailure;
  const factory AppFailure.fileTooLarge({required int maxBytes}) =
      FileTooLargeFailure;
  const factory AppFailure.unexpected([Object? cause]) = UnexpectedFailure;
}
