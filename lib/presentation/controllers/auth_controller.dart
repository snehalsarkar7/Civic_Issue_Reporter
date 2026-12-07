import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/auth/auth_service.dart';
import '../../services/firebase/firebase_bootstrap.dart';
import 'providers.dart';

class AuthState {
  final AuthUser? user;
  final bool isLoading;
  final String? errorMessage;
  final bool needsFirebaseSetup;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.errorMessage,
    this.needsFirebaseSetup = false,
  });

  bool get isAuthenticated => user != null;
  bool get isFirebaseConnected => FirebaseBootstrap.isInitialized;

  AuthState copyWith({
    AuthUser? Function()? user,
    bool? isLoading,
    String? Function()? errorMessage,
    bool? needsFirebaseSetup,
  }) {
    return AuthState(
      user: user != null ? user() : this.user,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      needsFirebaseSetup: needsFirebaseSetup ?? this.needsFirebaseSetup,
    );
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthController(authService);
});

class AuthController extends StateNotifier<AuthState> {
  final AuthService _authService;
  StreamSubscription<AuthUser?>? _authSub;

  AuthController(this._authService)
      : super(AuthState(user: _authService.getCurrentUser())) {
    _authSub = _authService.authStateChanges().listen((user) {
      if (mounted) {
        state = state.copyWith(user: () => user);
      }
    });
  }

  Future<bool> signInWithGoogle() async {
    state = state.copyWith(
      isLoading: true,
      errorMessage: () => null,
      needsFirebaseSetup: false,
    );
    try {
      final user = await _authService.signInWithGoogle();
      state = state.copyWith(
        user: () => user,
        isLoading: false,
        errorMessage: () => null,
      );
      return true;
    } on FirebaseNotConfiguredException catch (e) {
      state = state.copyWith(
        isLoading: false,
        needsFirebaseSetup: true,
        errorMessage: () => e.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: () => 'Google sign-in failed: $e',
      );
      return false;
    }
  }

  Future<void> signInDemo({
    String displayName = 'Citizen User',
    String email = 'citizen.demo@gmail.com',
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: () => null);
    final user = await _authService.signInDemo(
      displayName: displayName,
      email: email,
    );
    state = state.copyWith(
      user: () => user,
      isLoading: false,
      needsFirebaseSetup: false,
    );
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true, errorMessage: () => null);
    await _authService.signOut();
    state = state.copyWith(user: () => null, isLoading: false);
  }

  void clearError() {
    state = state.copyWith(errorMessage: () => null, needsFirebaseSetup: false);
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }
}
