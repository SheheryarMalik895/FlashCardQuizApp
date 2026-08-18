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
          final onStartupScreen =
              current == AppRoutes.splash || current == AppRoutes.onboarding;
          if (onStartupScreen) return;

          if (u == null) {
            if (current != AppRoutes.login && current != AppRoutes.register) {
              Get.offAllNamed(AppRoutes.login);
            }
          } else {
            if (current != AppRoutes.home) {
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
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}

