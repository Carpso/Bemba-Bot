import 'dart:math' show sqrt;

class TfidfVectorizer {
  final Map<String, double> _idfCache = {};

  List<String> _tokenize(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((t) => t.length > 1)
        .toList();
  }

  Map<String, double> _termFrequency(List<String> tokens) {
    final tf = <String, double>{};
    for (final token in tokens) {
      tf[token] = (tf[token] ?? 0) + 1;
    }
    final total = tokens.length;
    tf.updateAll((_, v) => v / total);
    return tf;
  }

  Map<String, double> computeIdf(List<List<String>> documents) {
    final idf = <String, double>{};
    final n = documents.length;

    for (final doc in documents) {
      final unique = doc.toSet();
      for (final term in unique) {
        idf[term] = (idf[term] ?? 0) + 1;
      }
    }

    for (final term in idf.keys) {
      idf[term] = 1.0 + (n / (idf[term]! + 1));
    }

    _idfCache.addAll(idf);
    return idf;
  }

  Map<String, double> transform(String text, [Map<String, double>? idf]) {
    final tokens = _tokenize(text);
    final tf = _termFrequency(tokens);
    final effectiveIdf = idf ?? _idfCache;

    final vector = <String, double>{};
    for (final term in tf.keys) {
      final tfVal = tf[term]!;
      final idfVal = effectiveIdf[term] ?? (1.0 + (100.0 / 1));
      vector[term] = tfVal * idfVal;
    }
    return vector;
  }

  double cosineSimilarity(Map<String, double> a, Map<String, double> b) {
    final allTerms = {...a.keys, ...b.keys};

    double dotProduct = 0, normA = 0, normB = 0;

    for (final term in allTerms) {
      final va = a[term] ?? 0.0;
      final vb = b[term] ?? 0.0;
      dotProduct += va * vb;
      normA += va * va;
      normB += vb * vb;
    }

    if (normA == 0 || normB == 0) return 0;
    return dotProduct / (sqrt(normA) * sqrt(normB));
  }

  double jaccardSimilarity(Set<String> a, Set<String> b) {
    final intersection = a.intersection(b).length;
    final union = a.union(b).length;
    return union == 0 ? 0 : intersection / union;
  }
}
