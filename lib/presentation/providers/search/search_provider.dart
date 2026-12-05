import 'package:e301_cinemapedia/domain/entities/search_result.dart';
import 'package:e301_cinemapedia/presentation/providers/search/search_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchProvider =
    StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  final repository = ref.watch(searchRepositoryProvider);
  return SearchNotifier(repository.searchMulti);
});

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

class SearchNotifier extends StateNotifier<SearchState> {
  final Future<List<SearchResult>> Function(String query) _search;

  SearchNotifier(this._search) : super(const SearchState());

  Future<void> search(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      clear();
      return;
    }

    state = state.copyWith(
      query: normalizedQuery,
      isLoading: true,
      results: [],
      clearError: true,
    );

    try {
      final results = await _search(normalizedQuery);
      if (!mounted || state.query != normalizedQuery) return;

      state = state.copyWith(
        isLoading: false,
        results: results,
        clearError: true,
      );
    } catch (_) {
      if (!mounted || state.query != normalizedQuery) return;

      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No se pudo realizar la búsqueda. Inténtalo de nuevo.',
      );
    }
  }

  void clear() {
    state = const SearchState();
  }
}
