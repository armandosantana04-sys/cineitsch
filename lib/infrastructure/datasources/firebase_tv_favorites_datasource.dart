import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:e301_cinemapedia/domain/datasources/tv_favorites_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';

class FirebaseTvFavoritesDatasource extends TvFavoritesDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  FirebaseTvFavoritesDatasource({required this.firestore, required this.auth});

  CollectionReference<Map<String, dynamic>> get _favoritesCollection {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('No hay un usuario autenticado.');
    }

    return firestore
        .collection('users')
        .doc(user.uid)
        .collection('tv_favorites');
  }

  TvShow _mapToTvShow(Map<String, dynamic> data) {
    return TvShow(
      adult: data['adult'] as bool? ?? false,
      backdropPath: data['backdropPath'] as String? ?? '',
      genreIds: List<String>.from(data['genreIds'] ?? const <String>[]),
      id: data['id'] as int,
      originalLanguage: data['originalLanguage'] as String? ?? '',
      originalName: data['originalName'] as String? ?? '',
      overview: data['overview'] as String? ?? '',
      popularity: (data['popularity'] as num? ?? 0).toDouble(),
      posterPath: data['posterPath'] as String? ?? '',
      firstAirDate: DateTime.tryParse(data['firstAirDate'] as String? ?? '') ??
          DateTime(1900),
      name: data['name'] as String? ?? '',
      voteAverage: (data['voteAverage'] as num? ?? 0).toDouble(),
      voteCount: data['voteCount'] as int? ?? 0,
    );
  }

  @override
  Stream<List<TvShow>> watchFavorites() {
    return auth.authStateChanges().asyncExpand((user) {
      if (user == null) {
        return Stream.value(<TvShow>[]);
      }

      final favoritesCollection = firestore
          .collection('users')
          .doc(user.uid)
          .collection('tv_favorites');

      return favoritesCollection.snapshots().map((snapshot) {
        return snapshot.docs
            .map((doc) => _mapToTvShow(doc.data()))
            .toList();
      });
    });
  }

  @override
  Future<void> addFavorite(TvShow tvShow) async {
    await _favoritesCollection.doc(tvShow.id.toString()).set({
      'adult': tvShow.adult,
      'backdropPath': tvShow.backdropPath,
      'genreIds': tvShow.genreIds,
      'id': tvShow.id,
      'originalLanguage': tvShow.originalLanguage,
      'originalName': tvShow.originalName,
      'overview': tvShow.overview,
      'popularity': tvShow.popularity,
      'posterPath': tvShow.posterPath,
      'firstAirDate': tvShow.firstAirDate.toIso8601String(),
      'name': tvShow.name,
      'voteAverage': tvShow.voteAverage,
      'voteCount': tvShow.voteCount,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> removeFavorite(int tvShowId) async {
    await _favoritesCollection.doc(tvShowId.toString()).delete();
  }
}
