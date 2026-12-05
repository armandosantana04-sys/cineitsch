import 'package:e301_cinemapedia/domain/entities/tv_show.dart';

abstract class TvFavoritesRepository {
  Stream<List<TvShow>> watchFavorites();

  Future<void> addFavorite(TvShow tvShow);

  Future<void> removeFavorite(int tvShowId);
}
