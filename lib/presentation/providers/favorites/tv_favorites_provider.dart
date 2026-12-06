import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/domain/repositories/tv_favorites_repository.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_tv_favorites_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/respositories/tv_favorites_repository_impl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:e301_cinemapedia/presentation/providers/auth/auth_provider.dart';

final tvFavoritesRepositoryProvider = Provider<TvFavoritesRepository>((ref) {
  final datasource = FirebaseTvFavoritesDatasource(
    firestore: FirebaseFirestore.instance,
    auth: FirebaseAuth.instance,
  );

  return TvFavoritesRepositoryImpl(datasource);
});

final tvFavoritesProvider = StreamProvider<List<TvShow>>((ref) {
  // Reconstruir la consulta cuando cambie el usuario autenticado.
  ref.watch(authStateProvider);

  return ref.watch(tvFavoritesRepositoryProvider).watchFavorites();
});
