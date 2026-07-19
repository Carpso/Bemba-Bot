import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuickReplies extends StatelessWidget {
  final void Function(String text) onTap;

  const QuickReplies({super.key, required this.onTap});

  static const _chips = [
    ('Mwapoleni mukwai', 'Greeting'),
    ('Ninshi ifyo?', 'Whats up'),
    ('Bible verse', 'Scripture'),
    ('Church service', 'Service times'),
    ('What can you do?', 'Help'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: _chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final (text, label) = _chips[index];
          return ActionChip(
            label: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 13),
            ),
            onPressed: () => onTap(text),
            avatar: Icon(
              _iconFor(label),
              size: 16,
              color: const Color(0xFF2E7D32),
            ),
            side: BorderSide(color: const Color(0xFF2E7D32).withAlpha(51)),
          );
        },
      ),
    );
  }

  IconData _iconFor(String label) {
    switch (label) {
      case 'Greeting':
        return Icons.waving_hand;
      case 'Whats up':
        return Icons.question_mark;
      case 'Scripture':
        return Icons.menu_book;
      case 'Service times':
        return Icons.church;
      case 'Help':
        return Icons.help_outline;
      default:
        return Icons.chat;
    }
  }
}
