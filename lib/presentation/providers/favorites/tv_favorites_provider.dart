import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/domain/repositories/tv_favorites_repository.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_tv_favorites_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/respositories/tv_favorites_repository_impl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvFavoritesRepositoryProvider = Provider<TvFavoritesRepository>((ref) {
  final datasource = FirebaseTvFavoritesDatasource(
    firestore: FirebaseFirestore.instance,
    auth: FirebaseAuth.instance,
  );

  return TvFavoritesRepositoryImpl(datasource);
});

final tvFavoritesProvider = StreamProvider<List<TvShow>>((ref) {
  return ref.watch(tvFavoritesRepositoryProvider).watchFavorites();
});
