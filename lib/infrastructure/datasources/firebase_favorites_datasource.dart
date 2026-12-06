import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:e301_cinemapedia/domain/datasources/favorites_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/movie.dart';

class FirebaseFavoritesDatasource extends FavoritesDatasource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  FirebaseFavoritesDatasource({required this.firestore, required this.auth});

  CollectionReference<Map<String, dynamic>> get _favoritesCollection {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('No hay un usuario autenticado.');
    }

    return firestore.collection('users').doc(user.uid).collection('favorites');
  }

  Movie _mapToMovie(Map<String, dynamic> data) {
    return Movie(
      adult: data['adult'] as bool,
      backdropPath: data['backdropPath'] as String,
      genreIds: List<String>.from(data['genreIds']),
      id: data['id'] as int,
      originalLanguage: data['originalLanguage'] as String,
      originalTitle: data['originalTitle'] as String,
      overview: data['overview'] as String,
      popularity: (data['popularity'] as num).toDouble(),
      posterPath: data['posterPath'] as String,
      releaseDate: DateTime.parse(data['releaseDate'] as String),
      title: data['title'] as String,
      video: data['video'] as bool,
      voteAverage: (data['voteAverage'] as num).toDouble(),
      voteCount: data['voteCount'] as int,
    );
  }

  @override
  Stream<List<Movie>> watchFavorites() {
    late final StreamController<List<Movie>> controller;
    StreamSubscription<User?>? authSubscription;
    StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
        favoritesSubscription;
    var sessionVersion = 0;

    controller = StreamController<List<Movie>>(
      onListen: () {
        authSubscription = auth.authStateChanges().listen(
          (user) async {
            final currentVersion = ++sessionVersion;

            await favoritesSubscription?.cancel();

            // Ignore an older session event if a newer one arrived meanwhile.
            if (currentVersion != sessionVersion || controller.isClosed) {
              return;
            }

            if (user == null) {
              controller.add(<Movie>[]);
              return;
            }

            final collection = firestore
                .collection('users')
                .doc(user.uid)
                .collection('favorites');

            favoritesSubscription = collection.snapshots().listen(
              (snapshot) {
                if (currentVersion != sessionVersion || controller.isClosed) {
                  return;
                }

                controller.add(
                  snapshot.docs
                      .map((doc) => _mapToMovie(doc.data()))
                      .toList(),
                );
              },
              onError: (Object error, StackTrace stackTrace) {
                if (currentVersion == sessionVersion && !controller.isClosed) {
                  controller.addError(error, stackTrace);
                }
              },
            );
          },
          onError: (Object error, StackTrace stackTrace) {
            if (!controller.isClosed) {
              controller.addError(error, stackTrace);
            }
          },
        );
      },
      onCancel: () async {
        sessionVersion++;
        await authSubscription?.cancel();
        await favoritesSubscription?.cancel();
      },
    );

    return controller.stream;
  }

  @override
  Future<void> addFavorite(Movie movie) async {
    await _favoritesCollection.doc(movie.id.toString()).set({
      'adult': movie.adult,
      'backdropPath': movie.backdropPath,
      'genreIds': movie.genreIds,
      'id': movie.id,
      'originalLanguage': movie.originalLanguage,
      'originalTitle': movie.originalTitle,
      'overview': movie.overview,
      'popularity': movie.popularity,
      'posterPath': movie.posterPath,
      'releaseDate': movie.releaseDate.toIso8601String(),
      'title': movie.title,
      'video': movie.video,
      'voteAverage': movie.voteAverage,
      'voteCount': movie.voteCount,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> removeFavorite(int movieId) async {
    await _favoritesCollection.doc(movieId.toString()).delete();
  }
}
