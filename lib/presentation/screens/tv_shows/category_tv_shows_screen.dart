import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_shows_by_genre_provider.dart';
import 'package:e301_cinemapedia/presentation/screens/movies/categories_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CategoryTvShowsScreen extends ConsumerWidget {
  final int genreId;

  const CategoryTvShowsScreen({super.key, required this.genreId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genre = tvShowGenres.firstWhere(
      (item) => item.id == genreId,
      orElse: () => const MovieGenre(0, 'Series', Icons.live_tv_outlined),
    );
    final tvShowsAsync = ref.watch(tvShowsByGenreProvider(genreId));

    return Scaffold(
      appBar: AppBar(title: Text(genre.name)),
      body: tvShowsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wifi_off_rounded, size: 42),
                const SizedBox(height: 12),
                const Text(
                  'No pudimos cargar esta categoría. Revisa tu conexión e inténtalo de nuevo.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () =>
                      ref.invalidate(tvShowsByGenreProvider(genreId)),
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        ),
        data: (tvShows) => tvShows.isEmpty
            ? const Center(
                child: Text('No encontramos series en esta categoría.'),
              )
            : GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: tvShows.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.52,
                ),
                itemBuilder: (context, index) {
                  final tvShow = tvShows[index];
                  return InkWell(
                    onTap: () => context.push('/tv-show/${tvShow.id}'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              tvShow.posterPath,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: Theme.of(context).colorScheme.surface,
                                child: const Center(
                                  child: Icon(Icons.live_tv_outlined),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          tvShow.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
