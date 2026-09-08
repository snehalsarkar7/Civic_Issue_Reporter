import '../../core/utils/platform_file.dart';

/// Service responsible for managing local file storage for civic reports.
/// Images captured or picked from the gallery are permanently copied to:
/// `<app_documents_directory>/civic_reports/{reportId}/photo_xxx.jpg`
class StorageService {
  /// Copies temporary image files into permanent local report storage.
  /// Returns the list of permanent absolute file paths.
  Future<List<String>> copyImagesToReportStorage({
    required String reportId,
    required List<String> sourceFilePaths,
  }) async {
    return PlatformFileHelper.copyImages(
      reportId: reportId,
      sourceFilePaths: sourceFilePaths,
    );
  }

  /// Deletes the folder and all files associated with a specific report.
  Future<void> deleteReportStorage(String reportId) async {
    await PlatformFileHelper.deleteDirectory(reportId);
  }

  /// Deletes all civic report folders and images from device storage.
  Future<void> clearAllStorage() async {
    await PlatformFileHelper.clearAll();
  }

  /// Calculates total bytes used by civic reports photos and returns formatted string and bytes.
  Future<int> getTotalStorageBytes() async {
    return PlatformFileHelper.getTotalBytes();
  }

  /// Formats byte count to human-readable string (KB / MB).
  static String formatBytes(int bytes) {
    if (bytes <= 0) return '0 KB';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
