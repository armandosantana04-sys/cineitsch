import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/presentation/providers/favorites/favorites_provider.dart';
import 'package:e301_cinemapedia/presentation/providers/favorites/tv_favorites_provider.dart';
import 'package:e301_cinemapedia/presentation/widgets/shared/custom_bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends ConsumerWidget {
  static const name = 'favorites-screen';

  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movies = ref.watch(favoritesProvider);
    final isLoading = ref.watch(favoritesLoadingProvider);
    final error = ref.watch(favoritesErrorProvider);
    final tvFavoritesAsync = ref.watch(tvFavoritesProvider);
    final tvShows = tvFavoritesAsync.valueOrNull ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Mis favoritos')),
      body: isLoading || tvFavoritesAsync.isLoading
          ? const Center(child: CircularProgressIndicator())
          : error != null || tvFavoritesAsync.hasError
              ? const Center(
                  child: Text('No se pudieron cargar tus favoritos.'),
                )
              : movies.isEmpty && tvShows.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.favorite_border_rounded,
                              size: 56,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Tu lista está vacía',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Guarda películas y programas de TV tocando el corazón en sus detalles.',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                      children: [
                        if (movies.isNotEmpty) ...[
                          Text(
                            'Películas',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 12),
                          _MovieFavoritesGrid(movies: movies),
                          const SizedBox(height: 24),
                        ],
                        if (tvShows.isNotEmpty) ...[
                          Text(
                            'Programas de TV',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 12),
                          _TvFavoritesGrid(tvShows: tvShows),
                        ],
                      ],
                    ),
      bottomNavigationBar: const CustomBottomNavigation(currentIndex: 4),
    );
  }
}

class _MovieFavoritesGrid extends StatelessWidget {
  final List<Movie> movies;

  const _MovieFavoritesGrid({required this.movies});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: movies.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
        childAspectRatio: 0.52,
      ),
      itemBuilder: (context, index) {
        final movie = movies[index];
        return _FavoritePoster(
          title: movie.title,
          posterPath: movie.posterPath,
          onTap: () => context.push('/movie/${movie.id}'),
        );
      },
    );
  }
}

class _TvFavoritesGrid extends StatelessWidget {
  final List<TvShow> tvShows;

  const _TvFavoritesGrid({required this.tvShows});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: tvShows.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
        childAspectRatio: 0.52,
      ),
      itemBuilder: (context, index) {
        final tvShow = tvShows[index];
        return _FavoritePoster(
          title: tvShow.name,
          posterPath: tvShow.posterPath,
          onTap: () => context.push('/tv-show/${tvShow.id}'),
        );
      },
    );
  }
}

class _FavoritePoster extends StatelessWidget {
  final String title;
  final String posterPath;
  final VoidCallback onTap;

  const _FavoritePoster({
    required this.title,
    required this.posterPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                posterPath,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Theme.of(context).colorScheme.surface,
                  child: const Center(
                    child: Icon(Icons.movie_outlined),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}
