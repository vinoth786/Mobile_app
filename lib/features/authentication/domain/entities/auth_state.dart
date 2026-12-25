import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/features/authentication/domain/entities/app_user.dart';

part 'auth_state.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  /// Browsing without an account.
  const factory AuthState.guest() = GuestState;

  /// A session exists, but the optional biometric lock is not opened yet.
  const factory AuthState.locked(AppUser user) = LockedState;
  const factory AuthState.authenticated(AppUser user) = AuthenticatedState;
  const AuthState._();

  AppUser? get userOrNull => switch (this) {
    AuthenticatedState(:final user) => user,
    _ => null,
  };
}
