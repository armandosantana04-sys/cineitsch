import 'package:e301_cinemapedia/domain/entities/movie.dart';

abstract class FavoritesRepository {
  Stream<List<Movie>> watchFavorites();

  Future<void> addFavorite(Movie movie);

  Future<void> removeFavorite(int movieId);
}
