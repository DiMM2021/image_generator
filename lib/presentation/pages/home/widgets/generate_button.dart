import 'package:flutter/cupertino.dart';

class GenerateButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onPressed;

  const GenerateButton({
    super.key,
    required this.enabled,
    required this.onPressed,
  });

  static const accentColor = Color(0xFFFFACAC);

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      onPressed: enabled ? onPressed : null,
      borderRadius: BorderRadius.circular(14),
      padding: const EdgeInsets.symmetric(vertical: 16),
      color: enabled ? accentColor : accentColor.withAlpha(100),
      child: const Text(
        'Generate',
        style: TextStyle(
          fontSize: 18,
          color: CupertinoColors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
