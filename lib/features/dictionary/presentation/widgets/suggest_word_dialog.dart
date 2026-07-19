import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SuggestWordDialog extends ConsumerStatefulWidget {
  final String? initialEnglish;
  final String? initialContext;

  const SuggestWordDialog({
    super.key,
    this.initialEnglish,
    this.initialContext,
  });

  @override
  ConsumerState<SuggestWordDialog> createState() => _SuggestWordDialogState();
}

class _SuggestWordDialogState extends ConsumerState<SuggestWordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _englishCtrl = TextEditingController();
  final _bembaCtrl = TextEditingController();
  final _contextCtrl = TextEditingController();
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialEnglish != null) {
      _englishCtrl.text = widget.initialEnglish!;
    }
    if (widget.initialContext != null) {
      _contextCtrl.text = widget.initialContext!;
    }
  }

  @override
  void dispose() {
    _englishCtrl.dispose();
    _bembaCtrl.dispose();
    _contextCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);

    try {
      await Supabase.instance.client.rpc(
        'submit_suggestion',
        params: {
          'p_english': _englishCtrl.text.trim(),
          'p_bemba': _bembaCtrl.text.trim().isEmpty
              ? null
              : _bembaCtrl.text.trim(),
          'p_context': _contextCtrl.text.trim().isEmpty
              ? null
              : _contextCtrl.text.trim(),
        },
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Natotela! Your suggestion has been submitted.',
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _submitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to submit: $e',
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Suggest a Word',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Help grow the Bemba dictionary by submitting a new word or translation.',
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _englishCtrl,
                  decoration: const InputDecoration(
                    labelText: 'English word / phrase *',
                    prefixIcon: Icon(Icons.translate),
                  ),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Required'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _bembaCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Bemba translation',
                    prefixIcon: Icon(Icons.language),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _contextCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Context / example sentence',
                    prefixIcon: Icon(Icons.short_text),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submitting ? null : _submit,
                    child: _submitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Submit Suggestion'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
