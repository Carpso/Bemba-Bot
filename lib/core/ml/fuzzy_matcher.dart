import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CachedDictionaryEntry {
  final String english;
  final String bemba;
  final String? phonetic;
  final String? partOfSpeech;
  final String? exampleEnglish;
  final String? exampleBemba;
  final String? grammaticalNotes;
  final List<String>? relatedTerms;
  final String category;

  CachedDictionaryEntry({
    required this.english,
    required this.bemba,
    this.phonetic,
    this.partOfSpeech,
    this.exampleEnglish,
    this.exampleBemba,
    this.grammaticalNotes,
    this.relatedTerms,
    this.category = 'general',
  });

  factory CachedDictionaryEntry.fromJson(Map<String, dynamic> json) {
    return CachedDictionaryEntry(
      english: json['english'] as String,
      bemba: json['bemba'] as String,
      phonetic: json['phonetic'] as String?,
      partOfSpeech: json['part_of_speech'] as String?,
      exampleEnglish: json['example_english'] as String?,
      exampleBemba: json['example_bemba'] as String?,
      grammaticalNotes: json['grammatical_notes'] as String?,
      relatedTerms: json['related_terms'] != null
          ? List<String>.from(json['related_terms'] as List)
          : null,
      category: json['category'] as String? ?? 'general',
    );
  }
}

class FuzzyMatcher {
  static const _cacheKey = 'dictionary_entries_cache';

  int _levenshtein(String a, String b) {
    final aLen = a.length;
    final bLen = b.length;
    final matrix = List.generate(aLen + 1, (_) => List.filled(bLen + 1, 0));

    for (var i = 0; i <= aLen; i++) { matrix[i][0] = i; }
    for (var j = 0; j <= bLen; j++) { matrix[0][j] = j; }

    for (var i = 1; i <= aLen; i++) {
      for (var j = 1; j <= bLen; j++) {
        final cost = a[i - 1] == b[j - 1] ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1,
          matrix[i][j - 1] + 1,
          matrix[i - 1][j - 1] + cost,
        ].reduce((a, b) => a < b ? a : b);
      }
    }

    return matrix[aLen][bLen];
  }

  double _similarity(String a, String b) {
    if (a.isEmpty && b.isEmpty) return 1.0;
    final dist = _levenshtein(a.toLowerCase(), b.toLowerCase());
    final maxLen = a.length > b.length ? a.length : b.length;
    return 1.0 - (dist / maxLen);
  }

  Future<List<CachedDictionaryEntry>> _loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_cacheKey);
    if (json == null) return [];
    final list = jsonDecode(json) as List;
    return list
        .map((e) => CachedDictionaryEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<CachedDictionaryEntry?> findBestMatch(String query) async {
    final entries = await _loadCache();
    if (entries.isEmpty) return null;

    final queryWords = query
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((w) => w.length > 1)
        .toList();

    CachedDictionaryEntry? bestEntry;
    double bestScore = 0;

    for (final entry in entries) {
      double score = 0;

      for (final qw in queryWords) {
        final enSim = _similarity(qw, entry.english.toLowerCase());
        final beSim = _similarity(qw, entry.bemba.toLowerCase());

        double wordScore = enSim > beSim ? enSim : beSim;

        if (entry.relatedTerms != null) {
          for (final rel in entry.relatedTerms!) {
            final relSim = _similarity(qw, rel.toLowerCase());
            if (relSim > wordScore) wordScore = relSim;
          }
        }

        if (wordScore > score) score = wordScore;
      }

      if (score > bestScore) {
        bestScore = score;
        bestEntry = entry;
      }
    }

    if (bestScore < 0.5 || bestEntry == null) return null;
    return bestEntry;
  }

  String formatResponse(CachedDictionaryEntry entry) {
    final phonetic = entry.phonetic != null ? ' (${entry.phonetic})' : '';
    final pos = entry.partOfSpeech != null ? ' [${entry.partOfSpeech}]' : '';

    var response =
        '"${entry.english}"$pos mu ciBemba ni "${entry.bemba}"$phonetic.';

    if (entry.exampleEnglish != null && entry.exampleBemba != null) {
      response +=
          ' Ishibi showilo: "${entry.exampleEnglish}" / "${entry.exampleBemba}".';
    }

    if (entry.grammaticalNotes != null) {
      response += ' Ifyabukulu: ${entry.grammaticalNotes}.';
    }

    response += ' Bushe mulefwaya ukwishiba fimbi?';
    return response;
  }
}
