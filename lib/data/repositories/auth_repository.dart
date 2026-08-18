import '../providers/firebase_auth_provider.dart';

class AuthRepository {
  final FirebaseAuthProvider _provider;

  AuthRepository(this._provider);

  get currentUser => _provider.currentUser;

  Future signIn(String email, String password) =>
      _provider.signInWithEmail(email, password);

  Future register(String email, String password) =>
      _provider.registerWithEmail(email, password);

  Future signOut() => _provider.signOut();
}
