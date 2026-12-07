import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import '../../firebase_options.dart';

/// Handles safe Firebase initialization so the app still runs cleanly in demo
/// mode before real Firebase project credentials are configured.
class FirebaseBootstrap {
  static bool _isInitialized = false;
  static String? _lastError;

  static bool get isInitialized => _isInitialized;
  static String? get lastError => _lastError;

  static bool hasValidOptions(FirebaseOptions options) {
    return options.apiKey.isNotEmpty &&
        !options.apiKey.startsWith('YOUR_') &&
        options.projectId.isNotEmpty &&
        !options.projectId.startsWith('YOUR_') &&
        options.appId.isNotEmpty &&
        !options.appId.startsWith('YOUR_');
  }

  static Future<bool> initialize() async {
    if (_isInitialized) return true;

    try {
      final options = DefaultFirebaseOptions.currentPlatform;
      if (!hasValidOptions(options)) {
        _isInitialized = false;
        _lastError =
            'Firebase placeholder credentials detected. Run "flutterfire configure" or update lib/firebase_options.dart to connect your Firebase project.';
        debugPrint(_lastError);
        return false;
      }

      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(options: options);
      }
      _isInitialized = true;
      _lastError = null;
      return true;
    } catch (e) {
      _isInitialized = false;
      _lastError = e.toString();
      debugPrint('Firebase initialization skipped/failed: $e');
      return false;
    }
  }
}
