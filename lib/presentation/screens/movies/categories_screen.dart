import 'package:e301_cinemapedia/presentation/widgets/shared/custom_bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MovieGenre {
  final int id;
  final String name;
  final IconData icon;

  const MovieGenre(this.id, this.name, this.icon);
}

const movieGenres = <MovieGenre>[
  MovieGenre(28, 'Acción', Icons.flash_on_rounded),
  MovieGenre(12, 'Aventura', Icons.explore_rounded),
  MovieGenre(16, 'Animación', Icons.animation_rounded),
  MovieGenre(35, 'Comedia', Icons.sentiment_very_satisfied_rounded),
  MovieGenre(80, 'Crimen', Icons.gavel_rounded),
  MovieGenre(99, 'Documental', Icons.video_library_rounded),
  MovieGenre(18, 'Drama', Icons.theater_comedy_rounded),
  MovieGenre(10751, 'Familia', Icons.family_restroom_rounded),
  MovieGenre(14, 'Fantasía', Icons.auto_awesome_rounded),
  MovieGenre(27, 'Terror', Icons.nightlight_rounded),
  MovieGenre(9648, 'Misterio', Icons.search_rounded),
  MovieGenre(10749, 'Romance', Icons.favorite_rounded),
  MovieGenre(878, 'Ciencia ficción', Icons.rocket_launch_rounded),
  MovieGenre(53, 'Suspenso', Icons.visibility_rounded),
  MovieGenre(10752, 'Bélica', Icons.shield_rounded),
  MovieGenre(37, 'Western', Icons.landscape_rounded),
];

class CategoriesScreen extends StatelessWidget {
  static const name = 'categories-screen';

  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Categorías')),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: movieGenres.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.55,
        ),
        itemBuilder: (context, index) {
          final genre = movieGenres[index];
          return Material(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => context.push('/category/${genre.id}'),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(genre.icon, color: colors.primary, size: 28),
                    Text(
                      genre.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const CustomBottomNavigation(currentIndex: 1),
    );
  }
}
