import 'package:e301_cinemapedia/presentation/providers/movies/movies_by_genre_provider.dart';
import 'package:e301_cinemapedia/presentation/screens/movies/categories_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CategoryMoviesScreen extends ConsumerWidget {
  final int genreId;

  const CategoryMoviesScreen({super.key, required this.genreId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genre = movieGenres.firstWhere(
      (item) => item.id == genreId,
      orElse: () => const MovieGenre(0, 'Películas', Icons.movie_outlined),
    );
    final moviesAsync = ref.watch(moviesByGenreProvider(genreId));

    return Scaffold(
      appBar: AppBar(title: Text(genre.name)),
      body: moviesAsync.when(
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
                      ref.invalidate(moviesByGenreProvider(genreId)),
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        ),
        data: (movies) => movies.isEmpty
            ? const Center(
                child: Text('No encontramos películas en esta categoría.'),
              )
            : GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: movies.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.52,
                ),
                itemBuilder: (context, index) {
                  final movie = movies[index];
                  return InkWell(
                    onTap: () => context.push('/movie/${movie.id}'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              movie.posterPath,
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
                          movie.title,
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
