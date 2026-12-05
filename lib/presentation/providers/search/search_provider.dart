import 'package:e301_cinemapedia/domain/entities/search_result.dart';
import 'package:e301_cinemapedia/presentation/providers/search/search_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchProvider =
    NotifierProvider<SearchNotifier, SearchState>(SearchNotifier.new);

class SearchState {
  final String query;
  final bool isLoading;
  final List<SearchResult> results;
  final String? errorMessage;

  const SearchState({
    this.query = '',
    this.isLoading = false,
    this.results = const [],
    this.errorMessage,
  });

  SearchState copyWith({
    String? query,
    bool? isLoading,
    List<SearchResult>? results,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SearchState(
      query: query ?? this.query,
      isLoading: isLoading ?? this.isLoading,
      results: results ?? this.results,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class SearchNotifier extends Notifier<SearchState> {
  int _requestId = 0;

  @override
  SearchState build() => const SearchState();

  Future<void> search(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      clear();
      return;
    }

    final requestId = ++_requestId;

    state = state.copyWith(
      query: normalizedQuery,
      isLoading: true,
      results: [],
      clearError: true,
    );

    try {
      final repository = ref.read(searchRepositoryProvider);
      final results = await repository.searchMulti(normalizedQuery);

      if (!ref.mounted || requestId != _requestId) return;

      state = state.copyWith(
        isLoading: false,
        results: results,
        clearError: true,
      );
    } catch (_) {
      if (!ref.mounted || requestId != _requestId) return;

      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No se pudo realizar la búsqueda. Inténtalo de nuevo.',
      );
    }
  }

  void clear() {
    _requestId++;
    state = const SearchState();
  }
}
