import 'package:e301_cinemapedia/infrastructure/datasources/tv_shows_moviedb_datasource.dart';
import 'package:e301_cinemapedia/infrastructure/respositories/tv_shows_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvShowsRepositoryProvider = Provider((ref) {
  return TvShowsRepositoryImpl(TvShowsMoviedbDatasource());
});
