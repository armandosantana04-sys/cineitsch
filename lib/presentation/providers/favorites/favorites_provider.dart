import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:flutter_riverpod/legacy.dart';

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<Movie>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<List<Movie>> {
  FavoritesNotifier() : super([]);

  bool isFavorite(int movieId) =>
      state.any((movie) => movie.id == movieId);

  void toggleFavorite(Movie movie) {
    if (isFavorite(movie.id)) {
      state = state.where((item) => item.id != movie.id).toList();
      return;
    }

    state = [...state, movie];
  }

  void removeFavorite(int movieId) {
    state = state.where((movie) => movie.id != movieId).toList();
  }
}
