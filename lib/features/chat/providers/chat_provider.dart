import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../core/ml/ml_engine.dart';
import '../data/chat_repository.dart';
import '../data/models/chat_message.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepository();
});

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final repository = ref.watch(chatRepositoryProvider);
  return ChatNotifier(repository);
});

class ChatState {
  final List<ChatMessage> messages;
  final bool isLoading;
  final bool isLimitReached;
  final bool isPremium;
  final int dailyUsed;
  final int dailyLimit;

  const ChatState({
    required this.messages,
    this.isLoading = false,
    this.isLimitReached = false,
    this.isPremium = false,
    this.dailyUsed = 0,
    this.dailyLimit = 20,
  });

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    bool? isLimitReached,
    bool? isPremium,
    int? dailyUsed,
    int? dailyLimit,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      isLimitReached: isLimitReached ?? this.isLimitReached,
      isPremium: isPremium ?? this.isPremium,
      dailyUsed: dailyUsed ?? this.dailyUsed,
      dailyLimit: dailyLimit ?? this.dailyLimit,
    );
  }
}

class ChatNotifier extends StateNotifier<ChatState> {
  final ChatRepository _repository;
  final _uuid = const Uuid();
  final _supabase = Supabase.instance.client;
  late final MLEngine _mlEngine;
  String? _sessionId;

  ChatNotifier(this._repository) : super(const ChatState(messages: [])) {
    _mlEngine = mlEngineProvider.instance;
    _initML();
  }

  Future<void> _initML() async {
    await _mlEngine.initialize();
  }

  Future<void> loadHistory() async {
    final history = await _repository.loadHistory();
    if (state.messages.isEmpty && history.isNotEmpty) {
      state = state.copyWith(messages: history);
    }
    if (state.messages.isEmpty) {
      _addWelcomeMessage();
    }
  }

  void _addWelcomeMessage() {
    final welcome = ChatMessage(
      id: _uuid.v4(),
      text: 'Mwabonwa mukwai! Ndi BembaBot, mwafwa wenu. '
          'Kuti mwipusha icimbi ico mulefwaya mu ciBemba nangu mu English.\n\n'
          'Hello! I am BembaBot, your assistant. You can ask me anything '
          'in Bemba or English.\n\n'
          '📌 Try: "Mwapoleni mukwai" or "How are you?" or "Bible verse"',
      sender: MessageSender.bot,
      timestamp: DateTime.now(),
    );
    state = state.copyWith(messages: [...state.messages, welcome]);
    _saveHistory();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || state.isLoading) return;

    final userMessage = ChatMessage(
      id: _uuid.v4(),
      text: text.trim(),
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    );

    final loadingMessage = ChatMessage(
      id: _uuid.v4(),
      text: '',
      sender: MessageSender.bot,
      timestamp: DateTime.now(),
      isLoading: true,
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage, loadingMessage],
      isLoading: true,
    );

    try {
      final count = await _repository.getMessageCount();
      if (count >= 20 && !state.isPremium) {
        state = state.copyWith(isLimitReached: true);
        return;
      }

      final localResult = await _mlEngine.processLocally(text.trim());

      String reply;

      if (localResult != null) {
        reply = localResult.response;

        await _repository.incrementMessageCount();
      } else {
        reply = _mlEngine.getLocalFallback(text.trim());
        if (reply.isNotEmpty) {
          await _repository.incrementMessageCount();
        } else {
          final userId = _supabase.auth.currentUser?.id;
          if (userId == null) throw Exception('User not authenticated');

          _sessionId ??= _uuid.v4();

          final response = await _supabase.functions.invoke(
            'chatbot',
            method: HttpMethod.post,
            body: {
              'message': text.trim(),
              'user_id': userId,
              'session_id': _sessionId,
            },
          );

          final data = response.data as Map<String, dynamic>;
          reply = data['response'] as String;

          await _repository.incrementMessageCount();
        }
      }

      final botMessage = ChatMessage(
        id: _uuid.v4(),
        text: reply,
        sender: MessageSender.bot,
        timestamp: DateTime.now(),
      );

      final messages = [...state.messages];
      messages.removeLast();
      messages.add(botMessage);

      state = state.copyWith(messages: messages, isLoading: false);
      _saveHistory();
    } catch (e) {
      debugPrint('Chat error: $e');

      final localFallback = _mlEngine.getLocalFallback(text.trim());
      final fallbackText = localFallback.isNotEmpty
          ? localFallback
          : 'Njelelwa, nalibeleka. Napauleni panono.\n'
              'Sorry, I encountered an error. Please try again.';

      final errorMessage = ChatMessage(
        id: _uuid.v4(),
        text: fallbackText,
        sender: MessageSender.bot,
        timestamp: DateTime.now(),
      );

      final messages = [...state.messages];
      messages.removeLast();
      messages.add(errorMessage);

      state = state.copyWith(messages: messages, isLoading: false);
    }
  }

  void _saveHistory() {
    _repository.saveHistory(state.messages);
  }

  void clearChat() {
    state = const ChatState(messages: []);
    _repository.saveHistory([]);
    _addWelcomeMessage();
  }

}
