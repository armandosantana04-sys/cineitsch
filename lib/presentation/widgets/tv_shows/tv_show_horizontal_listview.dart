import 'package:animate_do/animate_do.dart';
import 'package:e301_cinemapedia/config/helpers/human_formats.dart';
import 'package:e301_cinemapedia/domain/entities/tv_show.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TvShowHorizontalListview extends StatelessWidget {
  final List<TvShow> tvShows;
  final String? title;
  final String? subtitle;

  const TvShowHorizontalListview({
    super.key,
    required this.tvShows,
    this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth * 0.40).clamp(125.0, 175.0).toDouble();
        final posterHeight = cardWidth * 1.5;
        final hasHeader = title != null || subtitle != null;
        final headerHeight = hasHeader ? 54.0 : 8.0;

        return SizedBox(
          height: posterHeight + 82 + headerHeight,
          child: Column(
            children: [
              if (hasHeader) _Title(title: title, subtitle: subtitle),
              Expanded(
                child: ListView.builder(
                  itemCount: tvShows.length,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return FadeInRight(
                      child: _Slide(
                        tvShow: tvShows[index],
                        width: cardWidth,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Slide extends StatelessWidget {
  final TvShow tvShow;
  final double width;

  const _Slide({required this.tvShow, required this.width});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => context.push('/tv-show/${tvShow.id}'),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 2 / 3,
                child: Image.network(
                  tvShow.posterPath,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return FadeIn(child: child);
                    return const Center(child: CircularProgressIndicator());
                  },
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Theme.of(context).colorScheme.surface,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.image_not_supported_outlined,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 38,
            child: Text(
              tvShow.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textStyle.titleSmall,
            ),
          ),
          Row(
            children: [
              Icon(Icons.star_half, color: Colors.yellow.shade800, size: 16),
              const SizedBox(width: 4),
              Text(
                tvShow.voteAverage.toStringAsFixed(1),
                style: textStyle.bodySmall?.copyWith(
                  color: Colors.yellow.shade800,
                ),
              ),
              const Spacer(),
              Flexible(
                child: Text(
                  HumanFormats.number(tvShow.popularity),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle.bodySmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String? title;
  final String? subtitle;

  const _Title({this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
      child: Row(
        children: [
          if (title != null)
            Expanded(
              child: Text(
                title!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: titleStyle,
              ),
            ),
          if (subtitle != null) ...[
            const SizedBox(width: 8),
            Flexible(
              child: FilledButton.tonal(
                style: const ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {},
                child: Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
