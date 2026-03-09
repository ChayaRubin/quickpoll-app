import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/poll_provider.dart';
import 'poll_detail_screen.dart';
import '../utils/validators.dart';

class CreatePollScreen extends StatefulWidget {
  const CreatePollScreen({super.key});

  @override
  State<CreatePollScreen> createState() => _CreatePollScreenState();
}

class _CreatePollScreenState extends State<CreatePollScreen> {
  final _questionController = TextEditingController();
  final _optionControllers = <TextEditingController>[TextEditingController(), TextEditingController()];
  final _questionFocus = FocusNode();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _questionController.dispose();
    _questionFocus.dispose();
    for (final c in _optionControllers) {
      c.dispose();
    }
    super.dispose();
  }

  List<String> get _optionTexts =>
      _optionControllers.map((c) => c.text.trim()).where((t) => t.isNotEmpty).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Create Poll'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(kSpacingS),
          children: [
            TextFormField(
              controller: _questionController,
              focusNode: _questionFocus,
              decoration: InputDecoration(
                labelText: 'Question',
                hintText: 'e.g. Favorite Programming Language?',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(kButtonRadius)),
                filled: true,
                fillColor: AppColors.card,
              ),
              validator: (v) => validateNonEmpty(v, 'Question'),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: kSpacingM),
            const Text(
              'Options',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.text),
            ),
            const SizedBox(height: kSpacingXS),
            ...List.generate(_optionControllers.length, (i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: kSpacingXS),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _optionControllers[i],
                        decoration: InputDecoration(
                          hintText: 'Option ${i + 1}',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(kButtonRadius),
                          ),
                          filled: true,
                          fillColor: AppColors.card,
                        ),
                        validator: i < 2 ? (v) => validateNonEmpty(v, 'Option ${i + 1}') : null,
                      ),
                    ),
                    if (_optionControllers.length > 2)
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          setState(() {
                            _optionControllers[i].dispose();
                            _optionControllers.removeAt(i);
                          });
                        },
                      ),
                  ],
                ),
              );
            }),
            TextButton.icon(
              onPressed: () {
                setState(() => _optionControllers.add(TextEditingController()));
              },
              icon: const Icon(Icons.add),
              label: const Text('Add option'),
            ),
            const SizedBox(height: kSpacingL),
            FilledButton(
              onPressed: _submit,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kButtonRadius),
                ),
              ),
              child: const Text('Create Poll'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final question = _questionController.text.trim();
    final options = _optionTexts;
    if (validateNonEmpty(question, 'Question') != null) {
      _formKey.currentState?.validate();
      return;
    }
    if (validatePollOptions(options) != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('At least 2 non-empty options are required')),
      );
      return;
    }
    final provider = context.read<PollProvider>();
    final poll = await provider.createPoll(question, options);
    if (!context.mounted) return;
    if (poll != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Poll created!'), backgroundColor: AppColors.accent),
      );
      if (!context.mounted) return;
      Navigator.of(context).pop(true);
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => PollDetailScreen(pollId: poll.id),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Failed to create poll'), backgroundColor: Colors.red),
      );
    }
  }
}
