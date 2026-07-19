import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../data/models/dictionary_entry.dart';
import '../data/dictionary_repository.dart';

final dictionaryRepositoryProvider = Provider<DictionaryRepository>((ref) {
  return DictionaryRepository(Supabase.instance.client);
});

enum DictionaryView { search, category, browse }

class DictionaryState {
  final DictionaryView view;
  final String query;
  final String? selectedCategory;
  final List<DictionaryEntry> entries;
  final List<String> categories;
  final bool isLoading;
  final String? error;

  const DictionaryState({
    this.view = DictionaryView.browse,
    this.query = '',
    this.selectedCategory,
    this.entries = const [],
    this.categories = const [],
    this.isLoading = false,
    this.error,
  });

  DictionaryState copyWith({
    DictionaryView? view,
    String? query,
    String? selectedCategory,
    List<DictionaryEntry>? entries,
    List<String>? categories,
    bool? isLoading,
    String? error,
  }) {
    return DictionaryState(
      view: view ?? this.view,
      query: query ?? this.query,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      entries: entries ?? this.entries,
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class DictionaryNotifier extends StateNotifier<DictionaryState> {
  final DictionaryRepository _repository;

  DictionaryNotifier(this._repository) : super(const DictionaryState()) {
    loadCategories();
    loadAll();
  }

  Future<void> loadCategories() async {
    try {
      final categories = await _repository.getCategories();
      state = state.copyWith(categories: categories);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true, view: DictionaryView.browse);
    try {
      final entries = await _repository.getAll();
      state = state.copyWith(entries: entries, isLoading: false, error: null);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      await loadAll();
      return;
    }
    state = state.copyWith(
      query: query,
      isLoading: true,
      view: DictionaryView.search,
    );
    try {
      final entries = await _repository.search(query);
      state = state.copyWith(entries: entries, isLoading: false, error: null);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> selectCategory(String category) async {
    state = state.copyWith(
      selectedCategory: category,
      isLoading: true,
      view: DictionaryView.category,
    );
    try {
      final entries = await _repository.getByCategory(category);
      state = state.copyWith(entries: entries, isLoading: false, error: null);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearSearch() {
    state = state.copyWith(query: '', view: DictionaryView.browse);
    loadAll();
  }
}

final dictionaryProvider =
    StateNotifierProvider<DictionaryNotifier, DictionaryState>((ref) {
  return DictionaryNotifier(ref.watch(dictionaryRepositoryProvider));
});
