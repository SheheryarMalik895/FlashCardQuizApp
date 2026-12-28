import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../data/providers/firebase_auth_provider.dart';

class AuthService extends GetxService {
  final FirebaseAuthProvider _provider;
  final Rxn<User?> user = Rxn<User?>();
  StreamSubscription<User?>? _sub;

  AuthService(this._provider);

  @override
  void onInit() {
    super.onInit();
    try {
      if (Firebase.apps.isNotEmpty) {
        _sub = _provider.authStateChanges().listen((u) {
          user.value = u;
          final current = Get.currentRoute;
          // Do not navigate during app startup, splash, or onboarding
          if (current.isEmpty ||
              current == '/' ||
              current == AppRoutes.splash ||
              current == AppRoutes.onboarding) {
            return;
          }

          if (u == null) {
            // Only redirect to login if currently on an authenticated/protected route
            if (current != AppRoutes.login && current != AppRoutes.register) {
              Get.offAllNamed(AppRoutes.login);
            }
          } else {
            // Only redirect to home if currently on login or register
            if (current == AppRoutes.login || current == AppRoutes.register) {
              Get.offAllNamed(AppRoutes.home);
            }
          }
        });
      }
    } catch (e) {
      debugPrint('AuthService init error: $e');
    }
  }

  Future<void> signOut() async {
    try {
      await _provider.signOut();
      user.value = null;
    } catch (e) {
      debugPrint('SignOut error: $e');
    }
    // The auth state listener may already have opened the login screen.
    if (Get.currentRoute != AppRoutes.login) {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}

