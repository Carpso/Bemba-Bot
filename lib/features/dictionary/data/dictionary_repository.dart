import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'models/dictionary_entry.dart';

class DictionaryRepository {
  final SupabaseClient _supabase;
  static const _cacheKey = 'dictionary_entries_cache';
  static const _categoriesKey = 'dictionary_categories_cache';

  DictionaryRepository(this._supabase);

  Future<List<DictionaryEntry>> search(String query) async {
    try {
      final response = await _supabase
          .rpc('search_dictionary', params: {'p_query': query})
          .select();
      return (response as List)
          .map((e) => DictionaryEntry.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      final cached = await _loadCache();
      if (cached != null) {
        final q = query.toLowerCase();
        return cached.where((e) =>
            e.english.toLowerCase().contains(q) ||
            e.bemba.toLowerCase().contains(q) ||
            (e.relatedTerms?.any((t) => t.contains(q)) ?? false)).toList();
      }
      rethrow;
    }
  }

  Future<List<DictionaryEntry>> getByCategory(String category) async {
    try {
      final response = await _supabase
          .from('dictionary_entries')
          .select()
          .eq('category', category)
          .order('english');
      return (response as List)
          .map((e) => DictionaryEntry.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      final cached = await _loadCache();
      if (cached != null) {
        return cached.where((e) => e.category == category).toList();
      }
      rethrow;
    }
  }

  Future<List<DictionaryEntry>> getAll() async {
    try {
      final response = await _supabase
          .from('dictionary_entries')
          .select()
          .order('english')
          .limit(200);
      final entries = (response as List)
          .map((e) => DictionaryEntry.fromJson(e as Map<String, dynamic>))
          .toList();
      await _saveCache(entries);
      return entries;
    } catch (_) {
      final cached = await _loadCache();
      if (cached != null) return cached;
      rethrow;
    }
  }

  Future<List<String>> getCategories() async {
    try {
      final response = await _supabase
          .from('dictionary_entries')
          .select('category')
          .order('category');
      final categories = (response as List)
          .map((e) => e['category'] as String)
          .toSet()
          .toList()
        ..sort();
      await _saveCategories(categories);
      return categories;
    } catch (_) {
      final cached = await _loadCategories();
      if (cached != null) return cached;
      rethrow;
    }
  }

  Future<void> _saveCache(List<DictionaryEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final json = jsonEncode(entries.map((e) => e.toJson()).toList());
    await prefs.setString(_cacheKey, json);
  }

  Future<List<DictionaryEntry>?> _loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_cacheKey);
    if (json == null) return null;
    final list = jsonDecode(json) as List;
    return list
        .map((e) => DictionaryEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _saveCategories(List<String> categories) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_categoriesKey, categories);
  }

  Future<List<String>?> _loadCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getStringList(_categoriesKey);
    return cached;
  }
}
