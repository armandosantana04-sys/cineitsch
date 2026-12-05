import 'package:e301_cinemapedia/domain/entities/trailer.dart';
import 'package:e301_cinemapedia/presentation/providers/trailers/trailers_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

class TrailerSection extends ConsumerWidget {
  final String mediaType;
  final int mediaId;

  const TrailerSection({
    super.key,
    required this.mediaType,
    required this.mediaId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trailersAsync = mediaType == 'movie'
        ? ref.watch(movieTrailersProvider(mediaId))
        : ref.watch(tvShowTrailersProvider(mediaId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tráileres', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        trailersAsync.when(
          loading: () => const SizedBox(
            height: 150,
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stack) => const Text(
            'No se pudieron cargar los tráileres.',
          ),
          data: (trailers) {
            if (trailers.isEmpty) {
              return const Text('No hay tráileres disponibles.');
            }

            return SizedBox(
              height: 205,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: trailers.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final trailer = trailers[index];
                  return SizedBox(
                    width: 260,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Image.network(
                              'https://img.youtube.com/vi/${trailer.key}/hqdefault.jpg',
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Center(
                                child: Icon(Icons.movie_outlined, size: 40),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    trailer.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Ver tráiler en YouTube',
                                  onPressed: () => _openTrailer(
                                    context,
                                    trailer,
                                  ),
                                  icon: const Icon(
                                    Icons.play_circle_fill_rounded,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Future<void> _openTrailer(BuildContext context, Trailer trailer) async {
    final uri = Uri.https(
      'www.youtube.com',
      '/watch',
      {'v': trailer.key},
    );

    final opened = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir YouTube.')),
      );
    }
  }
}
