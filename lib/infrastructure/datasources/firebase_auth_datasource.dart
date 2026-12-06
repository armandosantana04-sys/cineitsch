import 'package:e301_cinemapedia/domain/entities/auth_user.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthDatasource {
  FirebaseAuthDatasource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  Stream<AuthUser?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map(_mapUser);
  }

  AuthUser? _mapUser(User? user) {
    if (user == null) return null;

    return AuthUser(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
    );
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _firebaseAuth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;
    if (user == null) {
      throw StateError('Firebase no devolvió el usuario recién creado.');
    }

    try {
      await user.updateDisplayName(name.trim());
    } catch (_) {
      // Evita dejar una cuenta incompleta si no se pudo guardar el nombre.
      try {
        await user.delete();
      } catch (_) {
        // Conserva el error original para que la pantalla informe el fallo.
      }
      rethrow;
    }
  }

  Future<void> sendPasswordResetEmail(String email) {
    return _firebaseAuth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> reauthenticate(String password) async {
    final user = _firebaseAuth.currentUser;

    if (user == null || user.email == null) {
      throw Exception('No hay un usuario autenticado con correo electrónico.');
    }

    final credential = EmailAuthProvider.credential(
      email: user.email!,
      password: password,
    );

    await user.reauthenticateWithCredential(credential);
  }

  Future<void> deleteAccount() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('No hay un usuario autenticado.');
    }

    await user.delete();
  }

  Future<void> signOut() => _firebaseAuth.signOut();
}
