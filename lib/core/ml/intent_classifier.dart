import 'intent_data.dart';
import 'tfidf_vectorizer.dart';

class IntentMatch {
  final IntentData intent;
  final double tfidfScore;
  final double jaccardScore;
  final double combinedScore;

  IntentMatch({
    required this.intent,
    required this.tfidfScore,
    required this.jaccardScore,
    required this.combinedScore,
  });
}

class IntentClassifier {
  final TfidfVectorizer _vectorizer;
  final List<IntentData> _intents;
  final Map<String, double> _idf;

  IntentClassifier(this._intents)
      : _vectorizer = TfidfVectorizer(),
        _idf = {} {
    _train();
  }

  void _train() {
    final documents = _intents
        .map((i) => i.keywords
            .expand((kw) => kw.split(RegExp(r'\s+')))
            .map((w) => w.toLowerCase())
            .where((w) => w.length > 1)
            .toList())
        .toList();

    _idf.addAll(_vectorizer.computeIdf(documents));
  }

  List<IntentMatch> classify(String message, {int topK = 3}) {
    final queryVec = _vectorizer.transform(message, _idf);
    final queryTokens = message
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((t) => t.length > 1)
        .toSet();

    final scores = <IntentMatch>[];

    for (final intent in _intents) {
      final keywordSet = intent.keywords
          .expand((kw) => kw.split(RegExp(r'\s+')))
          .map((w) => w.toLowerCase())
          .toSet();

      final intentDoc = keywordSet.join(' ');
      final intentVec = _vectorizer.transform(intentDoc, _idf);

      final tfidfScore = _vectorizer.cosineSimilarity(queryVec, intentVec);
      final jaccardScore = _vectorizer.jaccardSimilarity(queryTokens, keywordSet);

      final combinedScore = (tfidfScore * 0.6) + (jaccardScore * 0.4);

      if (combinedScore > 0) {
        scores.add(IntentMatch(
          intent: intent,
          tfidfScore: tfidfScore,
          jaccardScore: jaccardScore,
          combinedScore: combinedScore,
        ));
      }
    }

    scores.sort((a, b) => b.combinedScore.compareTo(a.combinedScore));

    return scores.take(topK).toList();
  }

  IntentMatch? bestMatch(String message, {double threshold = 0.15}) {
    final results = classify(message, topK: 1);
    if (results.isEmpty) return null;
    final match = results.first;
    if (match.combinedScore < threshold) return null;
    return match;
  }
}
