abstract final class AppConstants {
  static const pageSize = 20;

  /// Start loading the next page when this many pixels remain.
  static const paginationThreshold = 600.0;
  static const searchDebounce = Duration(milliseconds: 350);
  static const recentItemLimit = 20;
  static const maxPropertyPhotos = 20;
  static const maxImageBytes = 10 * 1024 * 1024;
  static const maxVideoBytes = 100 * 1024 * 1024;
  static const maxDocumentBytes = 10 * 1024 * 1024;
}
