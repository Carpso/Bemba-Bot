import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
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
  final _http = http.Client();
  final _uuid = const Uuid();
  final _supabase = Supabase.instance.client;

  ChatNotifier(this._repository) : super(const ChatState(messages: []));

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
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) throw Exception('User not authenticated');

      final count = await _repository.getMessageCount();
      if (count >= 20 && !state.isPremium) {
        state = state.copyWith(isLimitReached: true);
        return;
      }

      final response = await _supabase.functions.invoke(
        'chatbot',
        method: HttpMethod.post,
        body: {
          'message': text.trim(),
          'user_id': userId,
          'session_id': _uuid.v4(),
        },
      );

      final data = response.data as Map<String, dynamic>;
      final reply = data['response'] as String;

      await _repository.incrementMessageCount();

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

      final errorMessage = ChatMessage(
        id: _uuid.v4(),
        text: 'Njelelwa, nalibeleka. Napauleni panono.\n'
            'Sorry, I encountered an error. Please try again.',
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

  @override
  void dispose() {
    _http.close();
    super.dispose();
  }
}
