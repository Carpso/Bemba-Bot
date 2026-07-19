class DictionaryEntry {
  final String id;
  final String english;
  final String bemba;
  final String? phonetic;
  final String? partOfSpeech;
  final String category;
  final String? exampleEnglish;
  final String? exampleBemba;
  final String? grammaticalNotes;
  final List<String>? relatedTerms;

  const DictionaryEntry({
    required this.id,
    required this.english,
    required this.bemba,
    this.phonetic,
    this.partOfSpeech,
    required this.category,
    this.exampleEnglish,
    this.exampleBemba,
    this.grammaticalNotes,
    this.relatedTerms,
  });

  factory DictionaryEntry.fromJson(Map<String, dynamic> json) {
    return DictionaryEntry(
      id: json['id'] as String,
      english: json['english'] as String,
      bemba: json['bemba'] as String,
      phonetic: json['phonetic'] as String?,
      partOfSpeech: json['part_of_speech'] as String?,
      category: json['category'] as String? ?? 'general',
      exampleEnglish: json['example_english'] as String?,
      exampleBemba: json['example_bemba'] as String?,
      grammaticalNotes: json['grammatical_notes'] as String?,
      relatedTerms: json['related_terms'] != null
          ? List<String>.from(json['related_terms'] as List)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'english': english,
      'bemba': bemba,
      'phonetic': phonetic,
      'part_of_speech': partOfSpeech,
      'category': category,
      'example_english': exampleEnglish,
      'example_bemba': exampleBemba,
      'grammatical_notes': grammaticalNotes,
      'related_terms': relatedTerms,
    };
  }
}
