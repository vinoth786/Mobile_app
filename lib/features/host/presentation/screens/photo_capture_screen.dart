import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/permissions/permission_service.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

/// Takes several listing photos in a row, which the system camera app cannot
/// do. Returns the files when the host is done.
class PhotoCaptureScreen extends ConsumerStatefulWidget {
  const PhotoCaptureScreen({super.key});

  @override
  ConsumerState<PhotoCaptureScreen> createState() => _PhotoCaptureScreenState();
}

class _PhotoCaptureScreenState extends ConsumerState<PhotoCaptureScreen>
    with WidgetsBindingObserver {
  CameraController? _camera;
  Object? _error;
  bool _busy = false;
  final _photos = <File>[];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _open().ignore();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _camera?.dispose().ignore();
    super.dispose();
  }

  /// The camera has to be released while the app is in the background.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      final camera = _camera;
      setState(() => _camera = null);
      camera?.dispose().ignore();
    } else if (state == AppLifecycleState.resumed && _camera == null) {
      _open().ignore();
    }
  }

  Future<void> _open() async {
    if (_busy) return;
    _busy = true;
    CameraController? controller;
    try {
      await ref.read(permissionServiceProvider).require(Permission.camera);
      final cameras = await availableCameras();
      final back = cameras
          .where((item) => item.lensDirection == CameraLensDirection.back)
          .firstOrNull;
      if (back == null) throw const AppFailure.unexpected('no camera');
      controller = CameraController(
        back,
        ResolutionPreset.veryHigh,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) return await controller.dispose();
      setState(() {
        _camera = controller;
        _error = null;
      });
    } on Exception catch (error) {
      await controller?.dispose();
      if (mounted) setState(() => _error = error);
    } finally {
      _busy = false;
    }
  }

  Future<void> _capture() async {
    final camera = _camera;
    if (camera == null || camera.value.isTakingPicture) return;
    try {
      final file = await camera.takePicture();
      if (mounted) setState(() => _photos.add(File(file.path)));
    } on CameraException catch (error) {
      if (mounted) context.showFailure(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final camera = _camera;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.photoCount(_photos.length)),
        actions: [
          TextButton(
            onPressed: _photos.isEmpty ? null : () => context.pop(_photos),
            child: Text(context.l10n.done),
          ),
        ],
      ),
      body: _error != null
          ? ErrorState(error: _error!, onRetry: _open)
          : camera == null
          ? const Center(child: CircularProgressIndicator())
          : Center(child: CameraPreview(camera)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: camera == null
          ? null
          : FloatingActionButton.large(
              tooltip: context.l10n.takePhotos,
              onPressed: _capture,
              child: const Icon(LucideIcons.camera),
            ),
    );
  }
}
