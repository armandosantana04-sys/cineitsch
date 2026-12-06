import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/domain/repositories/favorites_repository.dart';
import 'package:e301_cinemapedia/presentation/providers/favorites/favorites_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final favoritesLoadingProvider = StateProvider<bool>((ref) => true);

final favoritesErrorProvider = StateProvider<String?>((ref) => null);

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<Movie>>(
  (ref) {
    final repository = ref.watch(favoritesRepositoryProvider);

    return FavoritesNotifier(
      repository,
      onLoadingChanged: (value) {
        ref.read(favoritesLoadingProvider.notifier).state = value;
      },
      onErrorChanged: (value) {
        ref.read(favoritesErrorProvider.notifier).state = value;
      },
    );
  },
);

class FavoritesNotifier extends StateNotifier<List<Movie>> {
  final FavoritesRepository _repository;

  final void Function(bool) onLoadingChanged;
  final void Function(String?) onErrorChanged;

  late final StreamSubscription<List<Movie>> _subscription;

  final Completer<void> _firstSnapshot = Completer<void>();

  Object? _loadError;

  FavoritesNotifier(
    this._repository, {
    required this.onLoadingChanged,
    required this.onErrorChanged,
  }) : super([]) {
    _listenToFavorites();
  }

  void _listenToFavorites() {
    onLoadingChanged(true);
    onErrorChanged(null);

    _subscription = _repository.watchFavorites().listen(
      (movies) {
        state = movies;
        _loadError = null;

        onLoadingChanged(false);
        onErrorChanged(null);

        if (!_firstSnapshot.isCompleted) {
          _firstSnapshot.complete();
        }
      },
            onError: (Object error, StackTrace stackTrace) {
        debugPrint('ERROR REAL AL CARGAR FAVORITOS: $error');
        debugPrintStack(stackTrace: stackTrace);

        _loadError = error;
        onLoadingChanged(false);
        onErrorChanged('No se pudieron cargar los favoritos.');

        if (!_firstSnapshot.isCompleted) {
          _firstSnapshot.complete();
        }
      },
    );
  }

  Future<void> _waitForInitialization() async {
    await _firstSnapshot.future;

    if (_loadError != null) {
      throw Exception('Error al cargar favoritos: $_loadError');
    }
  }

  bool isFavorite(int movieId) {
    return state.any((movie) => movie.id == movieId);
  }

  Future<void> toggleFavorite(Movie movie) async {
    await _waitForInitialization();

    if (isFavorite(movie.id)) {
      await _repository.removeFavorite(movie.id);
    } else {
      await _repository.addFavorite(movie);
    }
  }

  Future<void> removeFavorite(int movieId) async {
    await _waitForInitialization();

    await _repository.removeFavorite(movieId);
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
