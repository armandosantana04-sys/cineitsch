import 'package:animate_do/animate_do.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:e301_cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

class MoviesSlideshow extends StatelessWidget {
  final List<Movie> movies;

  const MoviesSlideshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    if (movies.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final height = (constraints.maxWidth * 0.58)
            .clamp(190.0, 300.0)
            .toDouble();

        return SizedBox(
          height: height,
          width: double.infinity,
          child: Swiper(
            viewportFraction: 0.84,
            scale: 0.94,
            autoplay: true,
            pagination: SwiperPagination(
              margin: const EdgeInsets.only(top: 0),
              builder: DotSwiperPaginationBuilder(
                color: color.secondary,
                activeColor: color.primary,
                size: 6,
                activeSize: 9,
              ),
            ),
            itemCount: movies.length,
            itemBuilder: (context, index) => _Slide(movie: movies[index]),
          ),
        );
      },
    );
  }
}

class _Slide extends StatelessWidget {
  final Movie movie;

  const _Slide({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            movie.backdropPath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Theme.of(context).colorScheme.surface,
              alignment: Alignment.center,
              child: const Icon(Icons.image_not_supported_outlined, size: 36),
            ),
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress != null) {
                return Container(
                  color: Theme.of(context).colorScheme.surface,
                  alignment: Alignment.center,
                  child: const CircularProgressIndicator(),
                );
              }
              return FadeIn(child: child);
            },
          ),
        ),
      ),
    );
  }
}
