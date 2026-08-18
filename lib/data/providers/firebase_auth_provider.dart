import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseAuthProvider {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  User? get currentUser {
    try {
      if (Firebase.apps.isNotEmpty) {
        return _auth.currentUser;
      }
    } catch (e) {
      debugPrint('Error getting currentUser: $e');
    }
    return null;
  }

  Stream<User?> authStateChanges() {
    try {
      if (Firebase.apps.isNotEmpty) {
        return _auth.authStateChanges();
      }
    } catch (e) {
      debugPrint('Firebase not initialized for authStateChanges: $e');
    }
    return const Stream.empty();
  }

  Future<UserCredential> signInWithEmail(String email, String password) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> registerWithEmail(String email, String password) {
    return _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    try {
      if (Firebase.apps.isNotEmpty) {
        await _auth.signOut();
      }
    } catch (e) {
      debugPrint('Error signing out: $e');
    }
  }
}

