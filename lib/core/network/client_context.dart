import 'dart:io' show Platform;

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'client_context.g.dart';

/// Values sent with every request so the backend can localize content and
/// price it. Mutable by design: the settings feature pushes changes here, and
/// rebuilding the Dio instance for a language switch would drop connections.
class ClientContext {
  String languageTag = 'en';
  String currency = 'INR';
  String country = 'IN';
  String timezone = 'Asia/Kolkata';
  String appVersion = '0.0.0';

  String get platform => Platform.operatingSystem;
}

@Riverpod(keepAlive: true)
ClientContext clientContext(Ref ref) => ClientContext();
