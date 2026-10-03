import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mem_lingua/features/auth/data/auth_service.dart';

/// Auth durum modeli
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final User? user;
  final String? errorMessage;

  const AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.user,
    this.errorMessage,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    User? user,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }
}

/// Auth Controller - Kullanıcı giriş/çıkış durumunu yönetir
class AuthController extends Notifier<AuthState> {
  late final AuthService _authService;

  @override
  AuthState build() {
    _authService = AuthService();
    final currentUser = _authService.currentUser;
    return AuthState(
      isAuthenticated: currentUser != null,
      user: currentUser,
    );
  }

  /// Email ile giriş
  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final credential = await _authService.signInWithEmail(email, password);
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: credential.user,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.message ?? 'Giriş başarısız',
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Email ile kayıt
  Future<bool> signUp(String email, String password, String name) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final credential =
          await _authService.signUpWithEmail(email, password, name);
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: credential.user,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.message ?? 'Kayıt başarısız',
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Google ile giriş
  Future<bool> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await _authService.signInWithGoogle();
      if (result != null) {
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          user: result.user,
        );
        return true;
      }
      state = state.copyWith(isLoading: false);
      return false;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Apple ile giriş
  Future<bool> signInWithApple() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      await _authService.signInWithApple();
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: _authService.currentUser,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  /// Çıkış yap
  Future<void> signOut() async {
    await _authService.signOut();
    state = const AuthState(
      isLoading: false,
      isAuthenticated: false,
      user: null,
    );
  }
}

/// Auth provider tanımı
final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(() => AuthController());

/// Auth stream provider - Anlık auth durumu değişikliklerini dinler
final authStateChangesProvider = StreamProvider<User?>((ref) {
  return AuthService().authStateChanges;
});
