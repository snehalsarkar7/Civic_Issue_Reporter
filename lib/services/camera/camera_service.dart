import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

/// Result wrapper for camera/gallery operations.
class ImagePickResult {
  final List<String> paths;
  final String? error;
  final bool permissionPermanentlyDenied;

  const ImagePickResult({
    required this.paths,
    this.error,
    this.permissionPermanentlyDenied = false,
  });

  bool get isSuccess => error == null;
}

/// Service wrapping image_picker with permission checks, error handling, and multi-selection limits.
class CameraService {
  final ImagePicker _picker;

  CameraService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  static const int maxImagesPerReport = 5;

  /// Checks and requests camera permission on mobile devices.
  Future<bool> requestCameraPermission() async {
    if (kIsWeb) return true;

    final status = await Permission.camera.status;
    if (status.isGranted) return true;

    final requestStatus = await Permission.camera.request();
    return requestStatus.isGranted;
  }

  /// Captures a photo using the native mobile camera (Rear lens by default).
  Future<ImagePickResult> capturePhoto() async {
    try {
      if (!kIsWeb) {
        final hasPermission = await requestCameraPermission();
        if (!hasPermission) {
          final status = await Permission.camera.status;
          if (status.isPermanentlyDenied) {
            return const ImagePickResult(
              paths: [],
              error: 'Camera permission is permanently denied. Please enable it in Settings.',
              permissionPermanentlyDenied: true,
            );
          }
          return const ImagePickResult(
            paths: [],
            error: 'Camera permission is required to capture evidence photos.',
          );
        }
      }

      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (photo == null) {
        return const ImagePickResult(paths: []);
      }

      return ImagePickResult(paths: [photo.path]);
    } catch (e) {
      return ImagePickResult(
        paths: [],
        error: 'Unable to open camera: ${e.toString()}',
      );
    }
  }

  /// Selects one or multiple photos from native gallery.
  Future<ImagePickResult> pickFromGallery({int currentCount = 0}) async {
    try {
      final int remainingAllowed = maxImagesPerReport - currentCount;
      if (remainingAllowed <= 0) {
        return const ImagePickResult(
          paths: [],
          error: 'Maximum of 5 photos allowed per report.',
        );
      }

      final List<XFile> pickedFiles = await _picker.pickMultiImage(
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (pickedFiles.isEmpty) {
        return const ImagePickResult(paths: []);
      }

      final limitedFiles = pickedFiles.take(remainingAllowed).map((f) => f.path).toList();
      return ImagePickResult(paths: limitedFiles);
    } catch (e) {
      return ImagePickResult(
        paths: [],
        error: 'Unable to access photo gallery: ${e.toString()}',
      );
    }
  }
}
