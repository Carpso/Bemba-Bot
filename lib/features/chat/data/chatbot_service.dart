import 'dart:convert';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/config/env.dart';
import 'models/chat_message.dart';

class ChatbotService {
  final SupabaseClient _supabase;
  final Uuid _uuid = const Uuid();

  ChatbotService(this._supabase);

  Future<String> sendMessage(String message, String userId) async {
    final sessionId = _uuid.v4();

    final response = await _supabase.functions.invoke(
      'chatbot',
      method: HttpMethod.post,
      body: {
        'message': message,
        'user_id': userId,
        'session_id': sessionId,
      },
    );

    final data = response.data as Map<String, dynamic>;
    return data['response'] as String;
  }

  Future<List<ChatMessage>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('chat_history');
    if (cached == null) return [];

    final List<dynamic> decoded = jsonDecode(cached);
    return decoded.map((e) {
      return ChatMessage(
        id: e['id'],
        text: e['text'],
        sender: e['sender'] == 'user' ? MessageSender.user : MessageSender.bot,
        timestamp: DateTime.parse(e['timestamp']),
      );
    }).toList();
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
    await prefs.setString('chat_history', encoded);
  }

  Future<bool> hasReachedDailyLimit(String userId) async {
    final countResult = await _supabase
        .rpc('get_daily_message_count', params: {'p_user_id': userId});
    final count = countResult as int? ?? 0;
    final isPremiumResult = await _supabase
        .rpc('check_subscription_active', params: {'p_user_id': userId});
    final isPremium = isPremiumResult as bool? ?? false;

    if (isPremium) return false;
    return count >= Env.freeDailyLimit;
  }

  Future<bool> isTrialActive(String userId) async {
    final profile = await _supabase
        .from('user_profiles')
        .select('trial_end')
        .eq('user_id', userId)
        .maybeSingle();

    if (profile == null) return false;
    final trialEnd = DateTime.parse(profile['trial_end'] as String);
    return trialEnd.isAfter(DateTime.now());
  }

  Future<void> startTrial(String userId) async {
    final now = DateTime.now();
    final end = now.add(Duration(days: Env.trialDurationDays));

    await _supabase.from('user_profiles').upsert({
      'user_id': userId,
      'trial_start': now.toIso8601String(),
      'trial_end': end.toIso8601String(),
      'subscription_tier': 'trial',
    });
  }

  Future<String?> getCurrentUserId() async {
    return _supabase.auth.currentUser?.id;
  }

  Future<void> signInAnonymously() async {
    await _supabase.auth.signInAnonymously();
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}
