import 'dart:async';

import 'package:e301_cinemapedia/domain/entities/search_result.dart';
import 'package:e301_cinemapedia/presentation/providers/search/search_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends ConsumerStatefulWidget {
  static const name = 'search-screen';

  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  void _onQueryChanged(String query) {
    _debounce?.cancel();

    if (query.trim().isEmpty) {
      ref.read(searchProvider.notifier).clear();
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 450), () {
      if (mounted) {
        ref.read(searchProvider.notifier).search(query);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(searchProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: _onQueryChanged,
              textInputAction: TextInputAction.search,
              onSubmitted: (query) {
                _debounce?.cancel();
                ref.read(searchProvider.notifier).search(query);
              },
              decoration: InputDecoration(
                hintText: 'Películas, series o actores...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: IconButton(
                  tooltip: 'Limpiar búsqueda',
                  onPressed: () {
                    _controller.clear();
                    ref.read(searchProvider.notifier).clear();
                  },
                  icon: const Icon(Icons.close_rounded),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          Expanded(
            child: _SearchBody(
              query: searchState.query,
              isLoading: searchState.isLoading,
              results: searchState.results,
              errorMessage: searchState.errorMessage,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBody extends StatelessWidget {
  final String query;
  final bool isLoading;
  final List<SearchResult> results;
  final String? errorMessage;

  const _SearchBody({
    required this.query,
    required this.isLoading,
    required this.results,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) {
      return const _SearchMessage(
        icon: Icons.movie_filter_outlined,
        message: 'Busca tus películas, series y actores favoritos.',
      );
    }

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return _SearchMessage(
        icon: Icons.wifi_off_rounded,
        message: errorMessage!,
      );
    }

    if (results.isEmpty) {
      return const _SearchMessage(
        icon: Icons.search_off_rounded,
        message: 'No encontramos resultados para tu búsqueda.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: results.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _SearchResultTile(
        result: results[index],
      ),
    );
  }
}

class _SearchMessage extends StatelessWidget {
  final IconData icon;
  final String message;

  const _SearchMessage({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _SearchResultTile extends StatelessWidget {
  final SearchResult result;

  const _SearchResultTile({required this.result});

  String get _typeLabel {
    switch (result.mediaType) {
      case 'movie':
        return 'Película';
      case 'tv':
        return 'Serie';
      case 'person':
        return 'Actor / Persona';
      default:
        return 'Contenido';
    }
  }

  void _openResult(BuildContext context) {
    if (result.mediaType == 'movie') {
      context.push('/movie/${result.id}');
    } else if (result.mediaType == 'tv') {
      context.push('/tv-show/${result.id}');
    } else if (result.mediaType == 'person') {
      context.push('/actor/${result.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = result.mediaType == 'person'
        ? result.profilePath
        : result.posterPath;
    final canOpen =
        result.mediaType == 'movie' ||
        result.mediaType == 'tv' ||
        result.mediaType == 'person';

    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: canOpen ? () => _openResult(context) : null,
        child: SizedBox(
          height: 116,
          child: Row(
            children: [
              Image.network(
                imageUrl,
                width: 82,
                height: 116,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => SizedBox(
                  width: 82,
                  height: 116,
                  child: Icon(
                    result.mediaType == 'person'
                        ? Icons.person_outline
                        : Icons.movie_outlined,
                    size: 34,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        result.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _typeLabel,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (result.overview.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Expanded(
                          child: Text(
                            result.overview,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (canOpen)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(Icons.chevron_right_rounded),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
