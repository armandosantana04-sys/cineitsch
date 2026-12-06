import 'package:e301_cinemapedia/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Stream<AuthUser?> get authStateChanges;

  Future<void> signIn({required String email, required String password});

  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> sendPasswordResetEmail(String email);
  
  Future<void> reauthenticate(String password);

  Future<void> deleteAccount();

  Future<void> signOut();
}
