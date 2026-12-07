import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../firebase/firebase_bootstrap.dart';
import '../preferences/preferences_service.dart';

const _googleServerClientId = String.fromEnvironment(
  'GOOGLE_SERVER_CLIENT_ID',
  defaultValue:
      '475925685675-ro6oggoqcedpkh216k1q9btl0s6ncu2g.apps.googleusercontent.com',
);

/// Unified signed-in user model supporting Firebase Google Auth and Demo mode.
class AuthUser {
  final String uid;
  final String displayName;
  final String email;
  final String? photoUrl;
  final bool isDemo;

  const AuthUser({
    required this.uid,
    required this.displayName,
    required this.email,
    this.photoUrl,
    this.isDemo = false,
  });

  factory AuthUser.fromFirebaseUser(User user) {
    return AuthUser(
      uid: user.uid,
      displayName: (user.displayName?.trim().isNotEmpty ?? false)
          ? user.displayName!.trim()
          : (user.email?.split('@').first ?? 'Civic Citizen'),
      email: user.email ?? '',
      photoUrl: user.photoURL,
      isDemo: false,
    );
  }

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'displayName': displayName,
    'email': email,
    'photoUrl': photoUrl,
    'isDemo': isDemo,
  };

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      uid: json['uid'] as String? ?? 'demo-user',
      displayName: json['displayName'] as String? ?? 'Citizen User',
      email: json['email'] as String? ?? '',
      photoUrl: json['photoUrl'] as String?,
      isDemo: json['isDemo'] as bool? ?? true,
    );
  }
}

class FirebaseNotConfiguredException implements Exception {
  final String message;
  const FirebaseNotConfiguredException(this.message);

  @override
  String toString() => message;
}

/// Manages Firebase Auth + Google Sign-In, with graceful local demo fallback
/// when Firebase credentials have not been configured yet.
class AuthService {
  final PreferencesService _preferences;
  bool _googleSignInInitialized = false;

  AuthService(this._preferences);

  bool get isFirebaseReady => FirebaseBootstrap.isInitialized;

  AuthUser? getCurrentUser() {
    if (isFirebaseReady) {
      final fbUser = FirebaseAuth.instance.currentUser;
      if (fbUser != null) {
        return AuthUser.fromFirebaseUser(fbUser);
      }
    }

    final demoRaw = _preferences.getDemoUserJson();
    if (demoRaw != null && demoRaw.isNotEmpty) {
      try {
        return AuthUser.fromJson(
          Map<String, dynamic>.from(jsonDecode(demoRaw) as Map),
        );
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  Stream<AuthUser?> authStateChanges() {
    if (!isFirebaseReady) {
      return Stream.value(getCurrentUser());
    }
    return FirebaseAuth.instance.authStateChanges().map((user) {
      if (user != null) return AuthUser.fromFirebaseUser(user);
      return getCurrentUser();
    });
  }

  Future<void> _ensureGoogleSignInInitialized() async {
    if (_googleSignInInitialized) return;
    if (defaultTargetPlatform == TargetPlatform.android &&
        _googleServerClientId.isEmpty) {
      throw const FirebaseNotConfiguredException(
        'Google Sign-In on Android needs the Web OAuth client ID. Enable Google sign-in in Firebase Authentication, add the Android SHA-1/SHA-256 fingerprints, then run with --dart-define=GOOGLE_SERVER_CLIENT_ID=<web-client-id>.',
      );
    }
    await GoogleSignIn.instance.initialize(
      serverClientId: _googleServerClientId.isEmpty
          ? null
          : _googleServerClientId,
    );
    _googleSignInInitialized = true;
  }

  /// Signs in using Google via Firebase Auth (Web popup or Native Google Sign-In).
  Future<AuthUser> signInWithGoogle() async {
    if (!isFirebaseReady) {
      throw const FirebaseNotConfiguredException(
        'Firebase is not connected yet. Add your Firebase project config to lib/firebase_options.dart (or run "flutterfire configure"), or continue in Demo Mode below.',
      );
    }

    final auth = FirebaseAuth.instance;

    if (kIsWeb) {
      final provider = GoogleAuthProvider()
        ..addScope('email')
        ..addScope('profile')
        ..setCustomParameters({'prompt': 'select_account'});
      final credential = await auth.signInWithPopup(provider);
      final user = credential.user;
      if (user == null) {
        throw Exception('Google sign-in did not return a user.');
      }
      await _preferences.setDemoUserJson(null);
      return AuthUser.fromFirebaseUser(user);
    }

    await _ensureGoogleSignInInitialized();
    final googleAccount = await GoogleSignIn.instance.authenticate(
      scopeHint: const ['email', 'profile'],
    );
    final idToken = googleAccount.authentication.idToken;
    final authz = await googleAccount.authorizationClient
        .authorizationForScopes(const ['email', 'profile']);

    final credential = GoogleAuthProvider.credential(
      idToken: idToken,
      accessToken: authz?.accessToken,
    );
    final userCredential = await auth.signInWithCredential(credential);
    final user = userCredential.user;
    if (user == null) {
      throw Exception('Firebase sign-in failed to return a user.');
    }
    await _preferences.setDemoUserJson(null);
    return AuthUser.fromFirebaseUser(user);
  }

  /// Signs in locally for UI preview & testing before Firebase is configured.
  Future<AuthUser> signInDemo({
    String displayName = 'Citizen User',
    String email = 'citizen.demo@gmail.com',
  }) async {
    final user = AuthUser(
      uid: 'demo-${email.hashCode.abs()}',
      displayName: displayName,
      email: email,
      isDemo: true,
    );
    await _preferences.setDemoUserJson(jsonEncode(user.toJson()));
    return user;
  }

  Future<void> signOut() async {
    await _preferences.setDemoUserJson(null);
    if (isFirebaseReady) {
      await FirebaseAuth.instance.signOut();
      if (!kIsWeb && _googleSignInInitialized) {
        try {
          await GoogleSignIn.instance.signOut();
        } catch (_) {
          // Ignore GoogleSignIn sign-out issues if session already expired
        }
      }
    }
  }
}
