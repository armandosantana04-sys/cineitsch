import 'package:e301_cinemapedia/domain/datasources/tv_shows_datasource.dart';
import 'package:e301_cinemapedia/domain/entities/trailer.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/domain/repositories/tv_shows_repository.dart';

class TvShowsRepositoryImpl extends TvShowsRepository {
  final TvShowsDatasource datasource;

  TvShowsRepositoryImpl(this.datasource);

  @override
  Future<List<TvShow>> getAiringToday({int page = 1}) {
    return datasource.getAiringToday(page: page);
  }

  @override
  Future<List<TvShow>> getOnTheAir({int page = 1}) {
    return datasource.getOnTheAir(page: page);
  }

  @override
  Future<List<TvShow>> getPopular({int page = 1}) {
    return datasource.getPopular(page: page);
  }

  @override
  Future<List<TvShow>> getTopRated({int page = 1}) {
    return datasource.getTopRated(page: page);
  }

  @override
  Future<List<TvShow>> getTvShowsByGenre(int genreId, {int page = 1}) {
    return datasource.getTvShowsByGenre(genreId, page: page);
  }

  @override
  Future<List<TvShow>> getSuggestedTvShows({int page = 1}) {
    return datasource.getSuggestedTvShows(page: page);
  }

  @override
  Future<TvShow> getTvShowById(String id) {
    return datasource.getTvShowById(id);
  }

  @override
  Future<List<Trailer>> getTvShowTrailers(String id) {
    return datasource.getTvShowTrailers(id);
  }
}
