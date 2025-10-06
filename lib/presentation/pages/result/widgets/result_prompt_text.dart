import 'package:flutter/cupertino.dart';

class ResultPromptText extends StatelessWidget {
  final String promptText;

  const ResultPromptText({super.key, required this.promptText});

  static const accentColor = Color(0xFFFFACAC);
  static const textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Your Prompt:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: accentColor,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: CupertinoColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: CupertinoColors.systemGrey5.withOpacity(0.4),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            promptText.isNotEmpty ? promptText : 'No description provided.',
            style: const TextStyle(fontSize: 16, color: textColor),
          ),
        ),
      ],
    );
  }
}
