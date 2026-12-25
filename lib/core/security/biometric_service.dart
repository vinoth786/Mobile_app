import 'package:local_auth/local_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/logging/app_logger.dart';

part 'biometric_service.g.dart';

/// Optional convenience lock for an existing session. It never replaces the
/// server-side sign-in.
class BiometricService {
  BiometricService(this._logger, [LocalAuthentication? auth])
    : _auth = auth ?? LocalAuthentication();

  final AppLogger _logger;
  final LocalAuthentication _auth;

  Future<bool> isAvailable() async {
    try {
      return await _auth.isDeviceSupported();
    } on Object catch (error) {
      _logger.warning('biometric.unavailable', {'error': '$error'});
      return false;
    }
  }

  /// Falls back to the device PIN, so a failed sensor cannot lock users out.
  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(localizedReason: reason);
    } on LocalAuthException catch (error) {
      _logger.info('biometric.rejected', {'code': error.code.name});
      return false;
    }
  }
}

@Riverpod(keepAlive: true)
BiometricService biometricService(Ref ref) =>
    BiometricService(ref.watch(appLoggerProvider));
