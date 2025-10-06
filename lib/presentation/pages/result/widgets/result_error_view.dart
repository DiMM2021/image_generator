import 'package:flutter/cupertino.dart';

class ResultErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ResultErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  static const accentColor = Color(0xFFFFACAC);
  static const textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          CupertinoIcons.exclamationmark_triangle_fill,
          color: accentColor,
          size: 64,
        ),
        const SizedBox(height: 16),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: textColor,
            fontSize: 17,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 28),
        CupertinoButton(
          borderRadius: BorderRadius.circular(14),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          color: accentColor,
          onPressed: onRetry,
          child: const Text(
            'Retry',
            style: TextStyle(
              fontSize: 18,
              color: CupertinoColors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
