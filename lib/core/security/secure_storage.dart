import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/logging/app_logger.dart';

part 'secure_storage.g.dart';

abstract interface class SecureStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<void> deleteAll();
}

class PlatformSecureStorage implements SecureStorage {
  const PlatformSecureStorage(this._logger);

  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      // Readable after the first unlock, never synced or restored elsewhere.
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  final AppLogger _logger;

  @override
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } on PlatformException catch (error, stackTrace) {
      // The Android key can be lost, for example after a device restore. The
      // stored value is then undecryptable, so treat it as a signed-out user.
      _logger.error(
        'secure_storage.read_failed',
        error: error.code,
        stackTrace: stackTrace,
      );
      await _storage.delete(key: key);
      return null;
    }
  }

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<void> deleteAll() => _storage.deleteAll();
}

@Riverpod(keepAlive: true)
SecureStorage secureStorage(Ref ref) =>
    PlatformSecureStorage(ref.watch(appLoggerProvider));
