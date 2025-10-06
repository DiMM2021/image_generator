import 'package:flutter/cupertino.dart';

class ResultActionButtons extends StatelessWidget {
  final VoidCallback onTryAnother;
  final VoidCallback onNewPrompt;

  const ResultActionButtons({
    super.key,
    required this.onTryAnother,
    required this.onNewPrompt,
  });

  static const accentColor = Color(0xFFFFACAC);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: double.infinity,
          child: CupertinoButton(
            borderRadius: BorderRadius.circular(14),
            padding: const EdgeInsets.symmetric(vertical: 16),
            color: accentColor,
            onPressed: onTryAnother,
            child: const Text(
              'Try another',
              style: TextStyle(
                fontSize: 18,
                color: CupertinoColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: CupertinoButton(
            borderRadius: BorderRadius.circular(14),
            padding: const EdgeInsets.symmetric(vertical: 16),
            color: accentColor.withAlpha(170),
            onPressed: onNewPrompt,
            child: const Text(
              'New prompt',
              style: TextStyle(
                fontSize: 18,
                color: CupertinoColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
