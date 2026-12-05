import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:e301_cinemapedia/presentation/providers/tv_shows/tv_shows_provider.dart';
import 'package:e301_cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TvShowsScreen extends ConsumerWidget {
  static const name = 'tv-shows-screen';

  const TvShowsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final airingToday = ref.watch(airingTodayProvider);
    final onTheAir = ref.watch(onTheAirProvider);
    final popular = ref.watch(popularTvShowsProvider);
    final topRated = ref.watch(topRatedTvShowsProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            flexibleSpace: const FlexibleSpaceBar(
              title: CustomAppbar(),
            ),
            expandedHeight: 130,
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              _TvShowSection(
                title: 'Al aire hoy',
                subtitle: 'Nuevos episodios',
                tvShows: airingToday,
              ),
              _TvShowSection(
                title: 'En emisión',
                subtitle: 'Actualmente',
                tvShows: onTheAir,
              ),
              _TvShowSection(
                title: 'Populares',
                tvShows: popular,
              ),
              _TvShowSection(
                title: 'Mejor calificadas',
                subtitle: 'De todos los tiempos',
                tvShows: topRated,
              ),
            ]),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavigation(currentIndex: 1),
    );
  }
}

class _TvShowSection extends StatelessWidget {
  final String title;
  final String? subtitle;
  final AsyncValue<List<TvShow>> tvShows;

  const _TvShowSection({
    required this.title,
    required this.tvShows,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return tvShows.when(
      data: (shows) => TvShowHorizontalListview(
        tvShows: shows,
        title: title,
        subtitle: subtitle,
      ),
      loading: () => const SizedBox(
        height: 350,
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stackTrace) => const SizedBox(
        height: 120,
        child: Center(
          child: Text('No se pudieron cargar las series'),
        ),
      ),
    );
  }
}
