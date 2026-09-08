import 'package:flutter/material.dart';

class PlatformFileHelper {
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

    return Image.network(
      path,
      fit: fit,
      errorBuilder: (_, __, ___) => fallback,
    );
  }

  static Future<List<String>> copyImages({
    required String reportId,
    required List<String> sourceFilePaths,
  }) async {
    return List<String>.from(sourceFilePaths);
  }

  static Future<void> deleteDirectory(String reportId) async {}

  static Future<void> clearAll() async {}

  static Future<int> getTotalBytes() async {
    return 0;
  }
}
