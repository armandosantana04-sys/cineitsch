import 'package:e301_cinemapedia/domain/datasources/tv_favorites_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/domain/repositories/tv_favorites_repository.dart';

class TvFavoritesRepositoryImpl extends TvFavoritesRepository {
  final TvFavoritesDatasource datasource;

  TvFavoritesRepositoryImpl(this.datasource);

  @override
  Stream<List<TvShow>> watchFavorites() => datasource.watchFavorites();

  @override
  Future<void> addFavorite(TvShow tvShow) => datasource.addFavorite(tvShow);

  @override
  Future<void> removeFavorite(int tvShowId) =>
      datasource.removeFavorite(tvShowId);
}
