import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_shows_repository_provider.dart';

final airingTodayProvider = FutureProvider<List<TvShow>>((ref) {
  final repository = ref.watch(tvShowsRepositoryProvider);
  return repository.getAiringToday();
});

final onTheAirProvider = FutureProvider<List<TvShow>>((ref) {
  final repository = ref.watch(tvShowsRepositoryProvider);
  return repository.getOnTheAir();
});

final popularTvShowsProvider = FutureProvider<List<TvShow>>((ref) {
  final repository = ref.watch(tvShowsRepositoryProvider);
  return repository.getPopular();
});

final suggestedTvShowsProvider = FutureProvider((ref) {
  final repository = ref.watch(tvShowsRepositoryProvider);
  return repository.getSuggestedTvShows();
});

final topRatedTvShowsProvider = FutureProvider<List<TvShow>>((ref) {
  final repository = ref.watch(tvShowsRepositoryProvider);
  return repository.getTopRated();
});
