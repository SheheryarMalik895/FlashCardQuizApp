import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
        case 'user-not-found':
          return 'No user found for that email.';
        case 'wrong-password':
          return 'Incorrect password.';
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

  void _showAuthSnackbar(String title, String message, {bool isError = true}) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? const Color(0xFFFFEBEE) : const Color(0xFFE8F8F5),
      colorText: isError ? const Color(0xFFD32F2F) : const Color(0xFF00796B),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: Icon(
        isError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded,
        color: isError ? const Color(0xFFD32F2F) : const Color(0xFF00A89A),
      ),
      duration: const Duration(seconds: 4),
    );
  }


  Future<void> signOut() => _repo.signOut();
}
