import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/chat_provider.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input.dart';
import '../widgets/quick_replies.dart';
import '../../../dictionary/presentation/screens/dictionary_screen.dart';
import '../../../dictionary/presentation/widgets/suggest_word_dialog.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  int _currentTab = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(chatProvider.notifier).loadHistory();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage([String? text]) {
    final msg = text ?? _controller.text.trim();
    if (msg.isEmpty) return;

    ref.read(chatProvider.notifier).sendMessage(msg);
    _controller.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: 300.ms,
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatProvider);

    return Scaffold(
      appBar: _currentTab == 0
          ? AppBar(
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text('B', style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      )),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('BembaBot', style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      )),
                      Text('Online', style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.white70,
                      )),
                    ],
                  ),
                ],
              ),
              actions: [
                if (!state.isPremium)
                  TextButton.icon(
                    onPressed: () => context.push('/subscription'),
                    icon: const Icon(Icons.star,
                      color: Color(0xFFFFC107), size: 20),
                    label: Text('Premium', style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 13,
                    )),
                  ),
                PopupMenuButton<String>(
                  iconColor: Colors.white,
                  onSelected: (v) {
                    if (v == 'clear') ref.read(chatProvider.notifier).clearChat();
                    if (v == 'premium') context.push('/subscription');
                    if (v == 'suggest') {
                      showDialog(
                        context: context,
                        builder: (_) => const SuggestWordDialog(),
                      );
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'suggest', child: ListTile(
                      leading: Icon(Icons.lightbulb_outline),
                      title: Text('Suggest a word'),
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                    )),
                    const PopupMenuItem(value: 'clear', child: ListTile(
                      leading: Icon(Icons.delete_outline),
                      title: Text('Clear chat'),
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                    )),
                    const PopupMenuItem(value: 'premium', child: ListTile(
                      leading: Icon(Icons.star_outline),
                      title: Text('Premium'),
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                    )),
                  ],
                ),
              ],
            )
          : AppBar(
              title: Text('Dictionary', style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              )),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                  tooltip: 'Suggest a word',
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => const SuggestWordDialog(),
                  ),
                ),
              ],
            ),
      body: IndexedStack(
        index: _currentTab,
        children: [
          _buildChatTab(state),
          const DictionaryScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTab,
        onDestinationSelected: (i) => setState(() => _currentTab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Dictionary',
          ),
        ],
      ),
    );
  }

  Widget _buildChatTab(ChatState state) {
    return Column(
      children: [
        if (state.isLimitReached)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: const Color(0xFFFFF3E0),
            child: Row(
              children: [
                const Icon(Icons.info_outline,
                  color: Color(0xFFE65100), size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Daily limit reached. Get Premium for unlimited chat.',
                    style: GoogleFonts.poppins(fontSize: 13),
                  ),
                ),
                TextButton(
                  onPressed: () => context.push('/subscription'),
                  child: const Text('Upgrade'),
                ),
              ],
            ),
          ),
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.only(top: 8, bottom: 8),
            itemCount: state.messages.length,
            itemBuilder: (context, index) {
              return MessageBubble(message: state.messages[index]);
            },
          ),
        ),
        if (state.messages.length <= 2)
          QuickReplies(onTap: _sendMessage),
        ChatInput(
          controller: _controller,
          onSend: _sendMessage,
          isLoading: state.isLoading,
          isDisabled: state.isLimitReached,
        ),
      ],
    );
  }
}
