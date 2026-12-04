import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:e301_cinemapedia/domain/repositories/favorites_repository.dart';
import 'package:e301_cinemapedia/infrastructure/datasources/firebase_favorites_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/respositories/favorites_repository_impl.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  final datasource = FirebaseFavoritesDatasource(
    firestore: FirebaseFirestore.instance,
    auth: FirebaseAuth.instance,
  );

  return FavoritesRepositoryImpl(datasource);
});
