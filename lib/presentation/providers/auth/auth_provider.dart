import 'package:e301_cinemapedia/domain/repositories/auth_repository.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_auth_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/respositories/auth_repository_impl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final datasource = FirebaseAuthDatasource(ref.watch(firebaseAuthProvider));
  return AuthRepositoryImpl(datasource);
});

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});
