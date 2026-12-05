import 'package:e301_cinemapedia/domain/entities/trailer.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';

abstract class TvShowsRepository {
  Future<List<TvShow>> getAiringToday({int page = 1});

  Future<List<TvShow>> getOnTheAir({int page = 1});

  Future<List<TvShow>> getPopular({int page = 1});

  Future<List<TvShow>> getTopRated({int page = 1});

  Future<List<TvShow>> getTvShowsByGenre(int genreId, {int page = 1});

  Future<List<TvShow>> getSuggestedTvShows({int page = 1});

  Future<TvShow> getTvShowById(String id);

  Future<List<Trailer>> getTvShowTrailers(String id);
}
