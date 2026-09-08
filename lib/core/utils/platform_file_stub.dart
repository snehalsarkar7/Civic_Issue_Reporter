import 'package:flutter/material.dart';

abstract class PlatformFileHelper {
  static Widget buildImage({
    required String path,
    BoxFit fit = BoxFit.cover,
    Widget? errorWidget,
  }) {
    throw UnimplementedError();
  }

  static Future<List<String>> copyImages({
    required String reportId,
    required List<String> sourceFilePaths,
  }) {
    throw UnimplementedError();
  }

  static Future<void> deleteDirectory(String reportId) {
    throw UnimplementedError();
  }

  static Future<void> clearAll() {
    throw UnimplementedError();
  }

  static Future<int> getTotalBytes() {
    throw UnimplementedError();
  }
}
