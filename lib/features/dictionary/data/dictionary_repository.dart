import 'package:supabase_flutter/supabase_flutter.dart';
import 'models/dictionary_entry.dart';

class DictionaryRepository {
  final SupabaseClient _supabase;

  DictionaryRepository(this._supabase);

  Future<List<DictionaryEntry>> search(String query) async {
    final response = await _supabase
        .rpc('search_dictionary', params: {'p_query': query})
        .select();
    return (response as List)
        .map((e) => DictionaryEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<DictionaryEntry>> getByCategory(String category) async {
    final response = await _supabase
        .from('dictionary_entries')
        .select()
        .eq('category', category)
        .order('english');
    return (response as List)
        .map((e) => DictionaryEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<DictionaryEntry>> getAll() async {
    final response = await _supabase
        .from('dictionary_entries')
        .select()
        .order('english')
        .limit(200);
    return (response as List)
        .map((e) => DictionaryEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<String>> getCategories() async {
    final response = await _supabase
        .from('dictionary_entries')
        .select('category')
        .order('category');
    final categories = (response as List)
        .map((e) => e['category'] as String)
        .toSet()
        .toList()
      ..sort();
    return categories;
  }
}
