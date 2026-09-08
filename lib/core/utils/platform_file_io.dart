import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class PlatformFileHelper {
  static const String _reportsFolder = 'civic_reports';

  static Widget buildImage({
    required String path,
    BoxFit fit = BoxFit.cover,
    Widget? errorWidget,
  }) {
    final fallback = errorWidget ??
        const Center(
          child: Icon(Icons.broken_image, color: Colors.grey, size: 28),
        );

    if (path.isEmpty) return fallback;

    if (path.startsWith('http://') || path.startsWith('https://') || path.startsWith('blob:')) {
      return Image.network(
        path,
        fit: fit,
        errorBuilder: (_, __, ___) => fallback,
      );
    }

    try {
      final file = File(path);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: fit,
          errorBuilder: (_, __, ___) => fallback,
        );
      }
    } catch (_) {
      // Fallback
    }

    return fallback;
  }

  static Future<Directory> _getReportsDirectory() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final reportsDir = Directory(p.join(appDocDir.path, _reportsFolder));
    if (!await reportsDir.exists()) {
      await reportsDir.create(recursive: true);
    }
    return reportsDir;
  }

  static Future<Directory> _getReportDirectory(String reportId) async {
    final rootDir = await _getReportsDirectory();
    final reportDir = Directory(p.join(rootDir.path, reportId));
    if (!await reportDir.exists()) {
      await reportDir.create(recursive: true);
    }
    return reportDir;
  }

  static Future<List<String>> copyImages({
    required String reportId,
    required List<String> sourceFilePaths,
  }) async {
    try {
      final reportDir = await _getReportDirectory(reportId);
      final savedPaths = <String>[];

      for (int i = 0; i < sourceFilePaths.length; i++) {
        final sourcePath = sourceFilePaths[i];
        final sourceFile = File(sourcePath);

        if (await sourceFile.exists()) {
          final extension = p.extension(sourcePath).isNotEmpty ? p.extension(sourcePath) : '.jpg';
          final fileName = 'photo_${(i + 1).toString().padLeft(3, '0')}$extension';
          final targetPath = p.join(reportDir.path, fileName);
          final targetFile = await sourceFile.copy(targetPath);
          savedPaths.add(targetFile.path);
        } else {
          savedPaths.add(sourcePath);
        }
      }

      return savedPaths;
    } catch (_) {
      return List<String>.from(sourceFilePaths);
    }
  }

  static Future<void> deleteDirectory(String reportId) async {
    try {
      final rootDir = await _getReportsDirectory();
      final reportDir = Directory(p.join(rootDir.path, reportId));
      if (await reportDir.exists()) {
        await reportDir.delete(recursive: true);
      }
    } catch (_) {
      // Ignore
    }
  }

  static Future<void> clearAll() async {
    try {
      final rootDir = await _getReportsDirectory();
      if (await rootDir.exists()) {
        await rootDir.delete(recursive: true);
      }
    } catch (_) {
      // Ignore
    }
  }

  static Future<int> getTotalBytes() async {
    try {
      final rootDir = await _getReportsDirectory();
      if (!await rootDir.exists()) return 0;

      int totalBytes = 0;
      await for (final entity in rootDir.list(recursive: true, followLinks: false)) {
        if (entity is File) {
          totalBytes += await entity.length();
        }
      }
      return totalBytes;
    } catch (_) {
      return 0;
    }
  }
}
