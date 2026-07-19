import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/dictionary_provider.dart';
import '../widgets/dictionary_entry_card.dart';

class DictionaryScreen extends ConsumerStatefulWidget {
  const DictionaryScreen({super.key});

  @override
  ConsumerState<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends ConsumerState<DictionaryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dictionaryProvider);
    final theme = Theme.of(context);

    return Column(
      children: [
        _buildSearchBar(theme),
        if (state.view == DictionaryView.browse)
          _buildCategoryChips(state, theme),
        if (state.isLoading)
          const Expanded(
            child: Center(child: CircularProgressIndicator()),
          )
        else if (state.error != null)
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(dictionaryProvider.notifier).loadAll(),
              child: ListView(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.3,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          'Unable to load dictionary. Check your connection.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(color: Colors.grey.shade600),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        else if (state.entries.isEmpty)
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(dictionaryProvider.notifier).loadAll(),
              child: ListView(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.3,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 16),
                          Text(
                            'No entries found',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(dictionaryProvider.notifier).loadAll(),
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 16),
                itemCount: state.entries.length,
                itemBuilder: (context, index) {
                  return DictionaryEntryCard(entry: state.entries[index]);
                },
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          ref.read(dictionaryProvider.notifier).search(value);
        },
        decoration: InputDecoration(
          hintText: 'Search English or Bemba...',
          prefixIcon: const Icon(Icons.search, size: 22),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    ref.read(dictionaryProvider.notifier).clearSearch();
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildCategoryChips(DictionaryState state, ThemeData theme) {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(bottom: 4),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _categoryChip('All', null, state.selectedCategory, theme),
          ...state.categories.map((cat) => _categoryChip(
                _capitalize(cat),
                cat,
                state.selectedCategory,
                theme,
              )),
        ],
      ),
    );
  }

  Widget _categoryChip(
    String label,
    String? value,
    String? selected,
    ThemeData theme,
  ) {
    final isSelected = value == selected || (value == null && selected == null);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) {
          if (value == null) {
            ref.read(dictionaryProvider.notifier).loadAll();
          } else {
            ref.read(dictionaryProvider.notifier).selectCategory(value);
          }
        },
      ),
    );
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }
}
