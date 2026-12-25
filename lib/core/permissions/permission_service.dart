import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/app_failure.dart';

part 'permission_service.g.dart';

/// Single entry point for runtime permissions. Call it from the action that
/// needs the permission, never at startup.
class PermissionService {
  const PermissionService();

  /// Completes when granted, throws [PermissionDeniedFailure] otherwise.
  Future<void> require(Permission permission) async {
    final status = await permission.request();
    if (status.isGranted || status.isLimited || status.isProvisional) return;
    throw AppFailure.permissionDenied(
      permanent: status.isPermanentlyDenied || status.isRestricted,
    );
  }

  Future<bool> openSettings() => openAppSettings();
}

@Riverpod(keepAlive: true)
PermissionService permissionService(Ref ref) => const PermissionService();
