import 'dart:io';

import 'package:fc_native_video_thumbnail/fc_native_video_thumbnail.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:uuid/uuid.dart';

part 'media_service.g.dart';

/// Picks and prepares files. The system pickers run out of process, so
/// choosing a photo needs no gallery permission.
class MediaService {
  MediaService([ImagePicker? picker]) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  Future<File?> pickImage() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    return file == null ? null : File(file.path);
  }

  Future<List<File>> pickImages({required int limit}) async {
    // The platform picker rejects a limit below 2.
    if (limit < 2) return [?await pickImage()];
    final files = await _picker.pickMultiImage(limit: limit);
    // Old Android versions ignore the limit.
    return [for (final file in files.take(limit)) File(file.path)];
  }

  Future<File?> pickVideo() async {
    final file = await _picker.pickVideo(source: ImageSource.gallery);
    return file == null ? null : File(file.path);
  }

  /// Ownership or identity documents for property verification.
  Future<File?> pickDocument() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
    );
    final path = files.firstOrNull?.path;
    return path == null ? null : File(path);
  }

  /// Resizes and re-encodes natively, off the UI thread. Re-encoding also
  /// strips EXIF data, so a host's GPS position is not published.
  Future<File> compressImage(File source, {int maxSide = 2048}) async {
    final directory = await uploadDirectory();
    final result = await FlutterImageCompress.compressAndGetFile(
      source.path,
      p.join(directory.path, '${const Uuid().v4()}.jpg'),
      minWidth: maxSide,
      minHeight: maxSide,
      quality: 82,
    );
    if (result == null) throw const AppFailure.unsupportedFile();
    return File(result.path);
  }

  Future<File?> videoThumbnail(File video) async {
    final directory = await uploadDirectory();
    final path = p.join(directory.path, '${const Uuid().v4()}.jpg');
    final created = await FcNativeVideoThumbnail().saveThumbnailToFile(
      srcFile: video.path,
      destFile: path,
      width: 640,
      height: 640,
      format: 'jpeg',
      quality: 75,
    );
    return created ? File(path) : null;
  }

  static Future<Directory> uploadDirectory() async {
    final cache = await getTemporaryDirectory();
    return Directory(p.join(cache.path, 'uploads')).create(recursive: true);
  }
}

@Riverpod(keepAlive: true)
MediaService mediaService(Ref ref) => MediaService();
