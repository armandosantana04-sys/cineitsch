import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/presentation/providers/movies/movies_provider.dart';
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

    final collections = [
      ...ref.watch(nowPlayingMoviesProvider),
      ...ref.watch(popularMoviesProvider),
      ...ref.watch(topRatedMoviesProvider),
      ...ref.watch(upcomingMoviesProvider),
    ];

    final uniqueMovies = <int, Movie>{};
    for (final movie in collections) {
      if (movie.genreIds.contains(genreId.toString())) {
        uniqueMovies[movie.id] = movie;
      }
    }
    final movies = uniqueMovies.values.toList();

    return Scaffold(
      appBar: AppBar(title: Text(genre.name)),
      body: movies.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aún no hay películas de esta categoría entre los títulos cargados. Explora otras categorías o vuelve más tarde.',
                  textAlign: TextAlign.center,
                ),
              ),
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
    );
  }
}
