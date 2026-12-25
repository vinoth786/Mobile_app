import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/security/auth_tokens.dart';
import 'package:travluv/core/security/secure_storage.dart';

part 'token_store.g.dart';

/// Holds the session credentials in the Keychain / Android Keystore, with an
/// in-memory copy so that requests do not hit the platform channel each time.
class TokenStore {
  TokenStore(this._storage);

  static const _key = 'session.tokens';

  final SecureStorage _storage;
  Future<AuthTokens?>? _cached;

  Future<AuthTokens?> read() => _cached ??= _load();

  /// Both tokens are one entry, so a crash cannot leave a mismatched pair.
  Future<void> write(AuthTokens tokens) async {
    _cached = Future.value(tokens);
    await _storage.write(_key, jsonEncode(tokens.toJson()));
  }

  Future<void> clear() async {
    _cached = Future.value();
    await _storage.delete(_key);
  }

  Future<AuthTokens?> _load() async {
    final raw = await _storage.read(_key);
    if (raw == null) return null;
    try {
      return AuthTokens.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      // An unreadable entry is worthless; a new sign-in replaces it.
      await _storage.delete(_key);
      return null;
    }
  }
}

@Riverpod(keepAlive: true)
TokenStore tokenStore(Ref ref) => TokenStore(ref.watch(secureStorageProvider));
