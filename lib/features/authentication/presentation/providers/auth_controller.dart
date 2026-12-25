import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/security/biometric_service.dart';
import 'package:travluv/core/security/session_events.dart';
import 'package:travluv/core/storage/app_database.dart';
import 'package:travluv/core/storage/preferences_store.dart';
import 'package:travluv/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:travluv/features/authentication/domain/entities/app_user.dart';
import 'package:travluv/features/authentication/domain/entities/auth_state.dart';
import 'package:travluv/features/authentication/domain/repositories/auth_repository.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  AuthRepository get _repository => ref.read(authRepositoryProvider);
  PreferencesStore get _preferences => ref.read(preferencesStoreProvider);

  @override
  AuthState build() {
    final subscription = ref
        .watch(sessionEventsProvider)
        .expired
        .listen((_) => unawaited(_endSession()));
    ref.onDispose(subscription.cancel);
    return const AuthState.guest();
  }

  /// Called once during startup, before the first frame.
  Future<void> restore() async {
    try {
      final user = await _repository.restore();
      if (user == null) return;
      if (_preferences.getBool(PreferenceKey.biometricLock)) {
        state = AuthState.locked(user);
        return;
      }
      state = AuthState.authenticated(user);
      unawaited(_refreshUser());
    } on Object catch (error, stackTrace) {
      // A damaged session must never stop the app from starting.
      ref
          .read(appLoggerProvider)
          .error('auth.restore_failed', error: error, stackTrace: stackTrace);
      await _repository.clearLocalSession();
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    final user = await _repository.signIn(email: email, password: password);
    state = AuthState.authenticated(user);
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final user = await _repository.register(
      name: name,
      email: email,
      password: password,
    );
    state = AuthState.authenticated(user);
  }

  /// Returns whether the session was unlocked.
  Future<bool> unlock(String reason) async {
    final current = state;
    if (current is! LockedState) return true;
    if (!await ref.read(biometricServiceProvider).authenticate(reason)) {
      return false;
    }
    // The session may have expired while the prompt was open.
    if (state is! LockedState) return false;
    state = AuthState.authenticated(current.user);
    unawaited(_refreshUser());
    return true;
  }

  Future<void> becomeHost() async =>
      state = AuthState.authenticated(await _repository.becomeHost());

  Future<void> updateProfile({String? name, String? avatarUploadId}) async =>
      state = AuthState.authenticated(
        await _repository.updateProfile(
          name: name,
          avatarUploadId: avatarUploadId,
        ),
      );

  Future<void> signOut() async {
    await _repository.signOut();
    await _endSession();
  }

  Future<void> _refreshUser() async {
    try {
      final user = await _repository.refreshUser();
      if (state is AuthenticatedState) state = AuthState.authenticated(user);
    } on AppFailure catch (error) {
      // The cached profile stays valid while offline. An expired session is
      // reported separately through SessionEvents.
      ref.read(appLoggerProvider).info('auth.refresh_user_failed', {
        'type': '${error.runtimeType}',
      });
    }
  }

  Future<void> _endSession() async {
    await _repository.clearLocalSession();
    await ref.read(appDatabaseProvider).clearUserData();
    await _preferences.setBool(PreferenceKey.biometricLock, value: false);
    state = const AuthState.guest();
  }
}

/// Watch this in providers that hold personal data, so that they reset when
/// the account changes.
@Riverpod(keepAlive: true)
String? currentUserId(Ref ref) =>
    ref.watch(authControllerProvider.select((state) => state.userOrNull?.id));

@Riverpod(keepAlive: true)
AppUser? currentUser(Ref ref) =>
    ref.watch(authControllerProvider.select((state) => state.userOrNull));
