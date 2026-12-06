
import 'package:e301_cinemapedia/domain/repositories/auth_repository.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_account_deletion_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AccountDeletionService {
  AccountDeletionService({
    required this.authRepository,
    required this.deletionDatasource,
    required this.firebaseAuth,
  });

  final AuthRepository authRepository;
  final FirebaseAccountDeletionDatasource deletionDatasource;
  final FirebaseAuth firebaseAuth;

  Future<void> deleteAccount({
    required String password,
  }) async {
    final user = firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('No hay un usuario autenticado.');
    }

    final userId = user.uid;

    // Verificar nuevamente la identidad del usuario.
    await authRepository.reauthenticate(password);

    // Eliminar todos los datos personales de Firestore.
    await deletionDatasource.deleteUserData(userId);

    // Eliminar la cuenta de Firebase Authentication.
    await authRepository.deleteAccount();
  }
}
