import 'package:mime/mime.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/errors/app_failure.dart';

enum MediaKind {
  image(AppConstants.maxImageBytes, {
    'image/jpeg',
    'image/png',
    'image/webp',
    'image/heic',
  }),
  video(AppConstants.maxVideoBytes, {'video/mp4', 'video/quicktime'}),
  document(AppConstants.maxDocumentBytes, {
    'application/pdf',
    'image/jpeg',
    'image/png',
  });

  const MediaKind(this.maxBytes, this.mimeTypes);

  final int maxBytes;
  final Set<String> mimeTypes;
}

/// Returns the MIME type, or throws when the file is not acceptable.
///
/// The type comes from the leading bytes, not the extension, which is easy to
/// fake. The backend has to repeat both checks.
String validateMedia({
  required MediaKind kind,
  required String path,
  required List<int> header,
  required int length,
}) {
  final mimeType = lookupMimeType(path, headerBytes: header);
  if (mimeType == null || !kind.mimeTypes.contains(mimeType)) {
    throw const AppFailure.unsupportedFile();
  }
  if (length > kind.maxBytes) {
    throw AppFailure.fileTooLarge(maxBytes: kind.maxBytes);
  }
  return mimeType;
}
