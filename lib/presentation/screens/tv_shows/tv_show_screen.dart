import 'package:animate_do/animate_do.dart';
import 'package:e301_cinemapedia/domain/entities/actor.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/presentation/providers/favorites/tv_favorites_provider.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_show_cast_provider.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_show_info_provider.dart';
import 'package:e301_cinemapedia/presentation/widgets/shared/comments_section.dart';
import 'package:e301_cinemapedia/presentation/widgets/shared/trailer_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TvShowScreen extends ConsumerWidget {
  static const name = 'tv-show-screen';
  final String tvShowId;

  const TvShowScreen({super.key, required this.tvShowId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tvShowAsync = ref.watch(tvShowInfoProvider(tvShowId));
    return tvShowAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stack) => Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('No se pudo cargar la serie')),
      ),
      data: (tvShow) => _TvShowDetails(tvShow: tvShow),
    );
  }
}

class _TvShowDetails extends ConsumerWidget {
  final TvShow tvShow;
  const _TvShowDetails({required this.tvShow});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final headerHeight = (size.width * 0.75).clamp(250.0, 420.0).toDouble();
    final textStyle = Theme.of(context).textTheme;
    final castAsync = ref.watch(tvShowCastProvider(tvShow.id.toString()));
    final favoritesAsync = ref.watch(tvFavoritesProvider);
    final isFavorite =
        favoritesAsync.value?.any((favorite) => favorite.id == tvShow.id) ??
        false;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: headerHeight,
            pinned: true,
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                tvShow.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    tvShow.backdropPath,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: Colors.black),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black87,
                          Colors.black,
                        ],
                        stops: [0, 0.75, 1],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(tvShow.name, style: textStyle.titleLarge),
                      ),
                      IconButton(
                        tooltip: isFavorite
                            ? 'Quitar de favoritos'
                            : 'Agregar a favoritos',
                        onPressed: favoritesAsync.isLoading
                            ? null
                            : () async {
                                try {
                                  final repository = ref.read(
                                    tvFavoritesRepositoryProvider,
                                  );
                                  if (isFavorite) {
                                    await repository.removeFavorite(tvShow.id);
                                  } else {
                                    await repository.addFavorite(tvShow);
                                  }

                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        isFavorite
                                            ? 'Se quitó de tus favoritos'
                                            : 'Se agregó a tus favoritos',
                                      ),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                } catch (e, stackTrace) {
                                  debugPrint('ERROR AL ACTUALIZAR FAVORITOS DE PELÍCULAS: $e');
                                  debugPrintStack(stackTrace: stackTrace);

                                  if (!context.mounted) return;

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Error: $e'),
                                      duration: const Duration(seconds: 4),
                                    ),
                                  );
                                }
                              },
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: isFavorite
                              ? Theme.of(context).colorScheme.primary
                              : null,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 6),
                      Text(tvShow.voteAverage.toStringAsFixed(1)),
                      const SizedBox(width: 18),
                      const Icon(Icons.calendar_month_outlined),
                      const SizedBox(width: 6),
                      Text('${tvShow.firstAirDate.year}'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('Sinopsis', style: textStyle.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    tvShow.overview.isNotEmpty
                        ? tvShow.overview
                        : 'No hay sinopsis disponible para esta serie.',
                    style: textStyle.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  TrailerSection(mediaType: 'tv', mediaId: tvShow.id),
                  const SizedBox(height: 24),
                  Text('Reparto', style: textStyle.titleLarge),
                  const SizedBox(height: 12),
                  castAsync.when(
                    loading: () => const SizedBox(
                      height: 220,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (error, stack) =>
                        const Text('No se pudo cargar el reparto.'),
                    data: (actors) => _CastList(actors: actors),
                  ),
                  const SizedBox(height: 28),
                  CommentsSection(mediaType: 'tv', mediaId: tvShow.id),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CastList extends StatelessWidget {
  final List<Actor> actors;
  const _CastList({required this.actors});

  @override
  Widget build(BuildContext context) {
    if (actors.isEmpty) return const Text('No hay reparto disponible.');
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth * 0.32).clamp(105.0, 145.0).toDouble();
    final listHeight = (screenWidth * 0.58).clamp(220.0, 260.0).toDouble();

    return SizedBox(
      height: listHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: actors.length,
        itemBuilder: (context, index) {
          final actor = actors[index];
          return InkWell(
            onTap: () => context.push('/actor/${actor.id}'),
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              width: cardWidth,
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: FadeInRight(
                          child: Image.network(
                            actor.profilePath,
                            width: 123,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 123,
                              color: Theme.of(context).colorScheme.surface,
                              child: const Icon(Icons.person_outline, size: 40),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      actor.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      actor.character ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
