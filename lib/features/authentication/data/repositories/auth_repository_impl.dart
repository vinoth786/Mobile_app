import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/security/secure_storage.dart';
import 'package:travluv/core/security/token_store.dart';
import 'package:travluv/features/authentication/data/models/auth_dtos.dart';
import 'package:travluv/features/authentication/domain/entities/app_user.dart';
import 'package:travluv/features/authentication/domain/repositories/auth_repository.dart';

part 'auth_repository_impl.g.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._api, this._tokens, this._storage);

  static const _userKey = 'session.user';

  final ApiClient _api;
  final TokenStore _tokens;
  final SecureStorage _storage;

  @override
  Future<AppUser> signIn({required String email, required String password}) =>
      _startSession(ApiEndpoints.login, {'email': email, 'password': password});

  @override
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  }) => _startSession(ApiEndpoints.register, {
    'name': name,
    'email': email,
    'password': password,
  });

  @override
  Future<AppUser?> restore() async {
    if (await _tokens.read() == null) return null;
    final raw = await _storage.read(_userKey);
    if (raw == null) return null;
    return UserDto.fromJson(jsonDecode(raw) as Map<String, dynamic>).toEntity();
  }

  @override
  Future<AppUser> refreshUser() async =>
      _saveUser(await _api.getObject(ApiEndpoints.me, UserDto.fromJson));

  @override
  Future<AppUser> updateProfile({String? name, String? avatarUploadId}) async =>
      _saveUser(
        await _api.send(
          'PATCH',
          ApiEndpoints.me,
          UserDto.fromJson,
          body: {'name': ?name, 'avatar_upload_id': ?avatarUploadId},
        ),
      );

  @override
  Future<AppUser> becomeHost() => _startSession(ApiEndpoints.becomeHost, null);

  @override
  Future<void> signOut() async {
    final tokens = await _tokens.read();
    try {
      if (tokens != null) {
        await _api.command(
          'POST',
          ApiEndpoints.logout,
          body: {'refresh_token': tokens.refreshToken},
        );
      }
    } on AppFailure {
      // Offline sign-out still has to work. The server-side session then ends
      // when the refresh token expires.
    } finally {
      await clearLocalSession();
    }
  }

  @override
  Future<void> clearLocalSession() async {
    await _tokens.clear();
    await _storage.delete(_userKey);
  }

  Future<AppUser> _startSession(String path, Object? body) async {
    final session = await _api.send(
      'POST',
      path,
      SessionDto.fromJson,
      body: body,
    );
    await _tokens.write(session.tokens);
    return _saveUser(session.user);
  }

  Future<AppUser> _saveUser(UserDto user) async {
    await _storage.write(_userKey, jsonEncode(user.toJson()));
    return user.toEntity();
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(
  ref.watch(apiClientProvider),
  ref.watch(tokenStoreProvider),
  ref.watch(secureStorageProvider),
);
