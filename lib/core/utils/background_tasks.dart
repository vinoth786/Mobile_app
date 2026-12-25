import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:travluv/core/media/media_service.dart';
import 'package:travluv/core/storage/app_database.dart';
import 'package:workmanager/workmanager.dart';

const _cleanupTask = 'com.travluv.app.cleanup';
const _cacheLifetime = Duration(days: 30);
const _tempFileLifetime = Duration(days: 2);

/// Runs in its own isolate. It must not touch the session: a second isolate
/// that refreshes a rotating token would sign the user out.
@pragma('vm:entry-point')
void backgroundTaskDispatcher() {
  Workmanager().executeTask((task, _) async {
    WidgetsFlutterBinding.ensureInitialized();
    await runCleanup();
    return true;
  });
}

Future<void> trimCache(AppDatabase database) =>
    database.deleteResponsesOlderThan(_cacheLifetime);

/// Deletes stale offline data and leftovers of interrupted uploads.
Future<void> runCleanup() async {
  final database = AppDatabase();
  try {
    await trimCache(database);
  } finally {
    await database.close();
  }
  final limit = DateTime.now().subtract(_tempFileLifetime);
  final directory = await MediaService.uploadDirectory();
  await for (final entry in directory.list()) {
    if (entry is File && (await entry.stat()).modified.isBefore(limit)) {
      await entry.delete();
    }
  }
}

/// Android only. Weekly, and only while the battery is not low: the work is
/// optional.
Future<void> scheduleCleanup() async {
  final workmanager = Workmanager();
  await workmanager.initialize(backgroundTaskDispatcher);
  await workmanager.registerPeriodicTask(
    _cleanupTask,
    _cleanupTask,
    frequency: const Duration(days: 7),
    constraints: Constraints(
      networkType: NetworkType.notRequired,
      requiresBatteryNotLow: true,
    ),
  );
}
