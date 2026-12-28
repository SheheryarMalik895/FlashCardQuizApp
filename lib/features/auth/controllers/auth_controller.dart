import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../firebase_options.dart';

class AuthController extends GetxController {
  final AuthRepository _repo;

  final email = ''.obs;
  final password = ''.obs;
  final isLoading = false.obs;

  AuthController(this._repo);

  Future<void> signIn() async {
    if (!_validateFirebaseSetup()) return;
    try {
      isLoading.value = true;
      await _repo.signIn(email.value, password.value);
    } catch (e) {
      final msg = _mapAuthError(e);
      _showAuthSnackbar('Authentication Error', msg);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    if (!_validateFirebaseSetup()) return;
    try {
      isLoading.value = true;
      await _repo.register(email.value, password.value);
    } catch (e) {
      final msg = _mapAuthError(e);
      _showAuthSnackbar('Registration Error', msg);
    } finally {
      isLoading.value = false;
    }
  }

  String _mapAuthError(Object e) {
    if (e is FirebaseException) {
      if (e.code == 'no-app' || e.code == 'core/no-app') {
        return 'Firebase app is not initialized. Run flutterfire configure and restart the app.';
      }
      final msg = e.message ?? '';
      if (msg.contains('API key not valid') ||
          msg.contains('CONFIGURATION_NOT_FOUND')) {
        return 'Firebase config is invalid. Run flutterfire configure and use generated firebase_options.dart.';
      }
    }

    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'invalid-api-key':
          return 'Firebase API key is invalid. Reconfigure project using flutterfire configure.';
        case 'app-not-authorized':
          return 'App is not authorized for Firebase Auth. Check Firebase project/app configuration.';
        case 'operation-not-allowed':
          return 'Email/Password sign-in is disabled in Firebase Authentication.';
        case 'invalid-credential':
        case 'user-not-found':
        case 'wrong-password':
          return 'Incorrect email or password.';
        case 'user-disabled':
          return 'This account has been disabled.';
        case 'too-many-requests':
          return 'Too many attempts. Please wait a moment and try again.';
        case 'email-already-in-use':
          return 'Email already in use.';
        case 'invalid-email':
          return 'Invalid email address.';
        case 'weak-password':
          return 'Password is too weak.';
        case 'network-request-failed':
          return 'Network error. Check your connection.';
        default:
          final message = e.message ?? 'Authentication failed.';
          if (message.contains('CONFIGURATION_NOT_FOUND') ||
              message.contains('API key not valid')) {
            return 'Firebase config is invalid. Run flutterfire configure and use generated firebase_options.dart.';
          }
          return message;
      }
    }
    return e.toString();
  }

  bool _validateFirebaseSetup() {
    if (DefaultFirebaseOptions.isConfigured) return true;

    _showAuthSnackbar(
      'Firebase Not Configured',
      'Run flutterfire configure and replace lib/firebase_options.dart with generated values.',
    );
    return false;
  }

  void _showAuthSnackbar(String title, String message) {
    showAppSnackbar(
      title,
      message,
      isError: true,
      duration: const Duration(seconds: 4),
    );
  }

  Future<void> signOut() => _repo.signOut();
}
