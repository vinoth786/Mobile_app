import 'dart:io' show Platform;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_info.g.dart';

@Riverpod(keepAlive: true)
Future<PackageInfo> packageInfo(Ref ref) => PackageInfo.fromPlatform();

/// Model and OS version for the "signed-in devices" list. No hardware id or
/// advertising id is read.
@Riverpod(keepAlive: true)
Future<String> deviceLabel(Ref ref) async {
  final plugin = DeviceInfoPlugin();
  if (Platform.isAndroid) {
    final info = await plugin.androidInfo;
    return '${info.manufacturer} ${info.model} (Android ${info.version.release})';
  }
  if (Platform.isIOS) {
    final info = await plugin.iosInfo;
    return '${info.utsname.machine} (iOS ${info.systemVersion})';
  }
  return Platform.operatingSystem;
}
