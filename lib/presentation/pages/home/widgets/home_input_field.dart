import 'package:flutter/cupertino.dart';

class HomeInputField extends StatelessWidget {
  final TextEditingController controller;
  const HomeInputField({super.key, required this.controller});

  static const textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: controller,
      placeholder: 'Describe what you want to see…',
      placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
      maxLines: 4,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey5.withOpacity(0.5),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      style: const TextStyle(color: textColor, fontSize: 16),
    );
  }
}
