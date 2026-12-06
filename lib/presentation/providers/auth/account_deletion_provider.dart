import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_account_deletion_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/services/account_deletion_service.dart';
import 'package:e301_cinemapedia/presentation/providers/auth/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final accountDeletionProvider = Provider<AccountDeletionService>((ref) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);

  final deletionDatasource = FirebaseAccountDeletionDatasource(
    FirebaseFirestore.instance,
  );

  return AccountDeletionService(
    authRepository: ref.watch(authRepositoryProvider),
    deletionDatasource: deletionDatasource,
    firebaseAuth: firebaseAuth,
  );
});
