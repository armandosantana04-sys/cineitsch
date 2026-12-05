import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/presentation/providers/movies/movies_provider.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_shows_provider.dart';
import 'package:e301_cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SuggestionsScreen extends ConsumerWidget {
  static const name = 'suggestions-screen';

  const SuggestionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movies = ref.watch(suggestedMoviesProvider);
    final tvShows = ref.watch(suggestedTvShowsProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            flexibleSpace: const FlexibleSpaceBar(title: CustomAppbar()),
            expandedHeight: 130,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                'Sugerencias para ti',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              _SuggestedMoviesSection(movies: movies),
              _SuggestedTvShowsSection(tvShows: tvShows),
            ]),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavigation(currentIndex: 2),
    );
  }
}

class _SuggestedMoviesSection extends StatelessWidget {
  final AsyncValue<List<Movie>> movies;

  const _SuggestedMoviesSection({required this.movies});

  @override
  Widget build(BuildContext context) {
    return movies.when(
      data: (items) => items.isEmpty
          ? const _EmptySuggestions(message: 'No hay películas sugeridas por ahora.')
          : MovieHorizontalListview(
              movies: items,
              title: 'Películas sugeridas',
              subtitle: 'Tendencias de la semana',
            ),
      loading: () => const _SuggestionsLoader(),
      error: (error, stackTrace) => const _SuggestionsError(),
    );
  }
}

class _SuggestedTvShowsSection extends StatelessWidget {
  final AsyncValue<List<TvShow>> tvShows;

  const _SuggestedTvShowsSection({required this.tvShows});

  @override
  Widget build(BuildContext context) {
    return tvShows.when(
      data: (items) => items.isEmpty
          ? const _EmptySuggestions(message: 'No hay programas sugeridos por ahora.')
          : TvShowHorizontalListview(
              tvShows: items,
              title: 'Programas de TV sugeridos',
              subtitle: 'Tendencias de la semana',
            ),
      loading: () => const _SuggestionsLoader(),
      error: (error, stackTrace) => const _SuggestionsError(),
    );
  }
}

class _SuggestionsLoader extends StatelessWidget {
  const _SuggestionsLoader();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 180,
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _SuggestionsError extends StatelessWidget {
  const _SuggestionsError();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 140,
      child: Center(child: Text('No se pudieron cargar las sugerencias')),
    );
  }
}

class _EmptySuggestions extends StatelessWidget {
  final String message;

  const _EmptySuggestions({required this.message});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Center(child: Text(message)),
    );
  }
}
