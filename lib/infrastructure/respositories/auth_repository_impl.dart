import 'package:e301_cinemapedia/domain/repositories/auth_repository.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_auth_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._datasource);

  final FirebaseAuthDatasource _datasource;

  @override
  Stream<User?> get authStateChanges => _datasource.authStateChanges;

  @override
  Future<void> signIn({
    required String email,
    required String password,
  }) {
    return _datasource.signIn(email: email, password: password);
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) {
    return _datasource.register(
      name: name,
      email: email,
      password: password,
    );
  }

  @override
  Future<void> sendPasswordResetEmail(String email) {
    return _datasource.sendPasswordResetEmail(email);
  }

  @override
  Future<void> signOut() => _datasource.signOut();
}
