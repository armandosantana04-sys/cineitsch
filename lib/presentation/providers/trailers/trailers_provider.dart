import 'package:e301_cinemapedia/domain/entities/trailer.dart';
import 'package:e301_cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_shows_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieTrailersProvider =
    FutureProvider.family<List<Trailer>, int>((ref, movieId) {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getMovieTrailers(movieId.toString());
});

final tvShowTrailersProvider =
    FutureProvider.family<List<Trailer>, int>((ref, tvShowId) {
  final repository = ref.watch(tvShowsRepositoryProvider);
  return repository.getTvShowTrailers(tvShowId.toString());
});
