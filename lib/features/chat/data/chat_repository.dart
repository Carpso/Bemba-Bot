import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/chat_message.dart';

class ChatRepository {
  static const _historyKey = 'chat_history';
  static const _onboardingDoneKey = 'onboarding_done';

  Future<List<ChatMessage>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString(_historyKey);
    if (cached == null) return [];

    final List<dynamic> decoded = jsonDecode(cached);
    return decoded.map((e) => ChatMessage(
      id: e['id'],
      text: e['text'],
      sender: e['sender'] == 'user' ? MessageSender.user : MessageSender.bot,
      timestamp: DateTime.parse(e['timestamp']),
    )).toList();
  }

  Future<void> saveHistory(List<ChatMessage> messages) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      messages.map((m) => {
        'id': m.id,
        'text': m.text,
        'sender': m.sender == MessageSender.user ? 'user' : 'bot',
        'timestamp': m.timestamp.toIso8601String(),
      }).toList(),
    );
    await prefs.setString(_historyKey, encoded);
  }

  Future<bool> isOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingDoneKey) ?? false;
  }

  Future<void> setOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingDoneKey, true);
  }

  Future<int> getMessageCount() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final count = prefs.getInt('msg_count_$today') ?? 0;
    return count;
  }

  Future<void> incrementMessageCount() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final count = (prefs.getInt('msg_count_$today') ?? 0) + 1;
    await prefs.setInt('msg_count_$today', count);
  }
}
