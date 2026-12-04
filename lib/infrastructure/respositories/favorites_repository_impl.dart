import 'package:e301_cinemapedia/domain/datasources/favorites_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl extends FavoritesRepository {
  final FavoritesDatasource datasource;

  FavoritesRepositoryImpl(this.datasource);

  @override
  Stream<List<Movie>> watchFavorites() {
    return datasource.watchFavorites();
  }

  @override
  Future<void> addFavorite(Movie movie) {
    return datasource.addFavorite(movie);
  }

  @override
  Future<void> removeFavorite(int movieId) {
    return datasource.removeFavorite(movieId);
  }
}
