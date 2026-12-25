import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/failure_mapper.dart';
import 'package:travluv/core/media/media_rules.dart';
import 'package:travluv/core/media/media_service.dart';
import 'package:travluv/core/media/upload_service.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/features/host/data/repositories/host_repository_impl.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';

part 'photo_upload_controller.g.dart';

/// One file on its way to the listing. [error] is set when it failed.
typedef PhotoUpload = ({File file, double progress, Object? error});

@riverpod
class PhotoUploadController extends _$PhotoUploadController {
  @override
  List<PhotoUpload> build(String propertyId) => const [];

  /// Uploads one file after another. Parallel uploads would fight for the
  /// same mobile uplink and hold several decoded images in memory. A failed
  /// file stays in the list for a retry and does not stop the others.
  Future<void> upload(List<File> files) async {
    if (files.isEmpty) return;
    final media = ref.read(mediaServiceProvider);
    final uploads = ref.read(uploadServiceProvider);
    final host = ref.read(hostRepositoryProvider);
    final token = ref.cancelToken();
    state = [
      ...state,
      for (final file in files) (file: file, progress: 0.0, error: null),
    ];
    for (final file in files) {
      try {
        final id = await uploads.upload(
          await media.compressImage(file),
          kind: MediaKind.image,
          purpose: UploadPurpose.propertyPhoto,
          cancelToken: token,
          onProgress: (value) => _replace(file, progress: value),
        );
        await host.addPhotos(propertyId, [id]);
        if (!ref.mounted) return;
        state = [
          for (final item in state)
            if (item.file.path != file.path) item,
        ];
      } on Object catch (error) {
        if (!ref.mounted) return;
        _replace(file, error: mapToFailure(error));
      }
    }
    ref.invalidate(hostPropertiesProvider);
  }

  Future<void> retry(PhotoUpload item) {
    state = [
      for (final other in state)
        if (other.file.path != item.file.path) other,
    ];
    return upload([item.file]);
  }

  void _replace(File file, {double progress = 0, Object? error}) {
    if (!ref.mounted) return;
    state = [
      for (final item in state)
        item.file.path == file.path
            ? (file: file, progress: progress, error: error)
            : item,
    ];
  }
}
