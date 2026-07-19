import 'intent_classifier.dart';
import 'intent_data.dart';
import 'fuzzy_matcher.dart';

enum MLMethod { intent, dictionary, cloud }

class MLResult {
  final String response;
  final MLMethod method;
  final double confidence;
  final String? matchedIntent;

  MLResult({
    required this.response,
    required this.method,
    this.confidence = 0,
    this.matchedIntent,
  });
}

class MLEngine {
  final IntentClassifier _classifier;
  final FuzzyMatcher _fuzzyMatcher;
  bool _ready = false;

  MLEngine()
      : _classifier = IntentClassifier(IntentData.all),
        _fuzzyMatcher = FuzzyMatcher();

  Future<void> initialize() async {
    _ready = true;
  }

  bool get isReady => _ready;

  Future<MLResult?> processLocally(String message) async {
    if (!_ready) return null;

    final match = _classifier.bestMatch(message);
    if (match != null) {
      return MLResult(
        response: match.intent.bembaResponse,
        method: MLMethod.intent,
        confidence: match.combinedScore,
        matchedIntent: match.intent.intent,
      );
    }

    final dictMatch = await _fuzzyMatcher.findBestMatch(message);
    if (dictMatch != null) {
      return MLResult(
        response: _fuzzyMatcher.formatResponse(dictMatch),
        method: MLMethod.dictionary,
        confidence: 0.7,
      );
    }

    return null;
  }

  String getLocalFallback(String message) {
    final lower = message.toLowerCase();

    if (lower.contains('thank') || lower.contains('natotela') || lower.contains('twalumba')) {
      return 'Mwapoleni mukwai! Natanshi ukumfwa ifyo. Ninshi nalekutumikila.';
    }
    if (lower.contains('bye') || lower.contains('shalapo') || lower.contains('goodbye')) {
      return 'Shalapo mukwai! Lesa ape nawe. Twamona nimbi.';
    }
    if (lower.contains('how are you') || lower.contains('muli shani')) {
      return 'Ndi kabotu, natotela. Nomba we muli shani? Ninshi nalefwaya ukwishiba ifyo mulekala.';
    }
    if (lower.contains('help') || lower.contains('what can you do')) {
      return 'Ndingamwafwa pa: (1) Amashiwi ya mu ciBemba (2) Imisango ya shiwi lya Lesa (3) Imisango ya mapepo (4) Ukwishiba ifya church. Bushe mulefwaya pali cimo?';
    }
    if (lower.contains('jesus') || lower.contains('yesu') || lower.contains('god') || lower.contains('lesa')) {
      return 'Lesa akutemwa sana! "Ise tulitemwa pantu ye aletubatankene." 1 Yohane 4:19. Bushe pali icimbi ico mulefwaya ukwishiba?';
    }

    return '';
  }
}

final mlEngineProvider = MlEngineProvider();

class MlEngineProvider {
  MLEngine? _instance;

  MLEngine get instance {
    _instance ??= MLEngine();
    return _instance!;
  }
}
