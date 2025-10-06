import 'package:flutter/cupertino.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  static const accentColor = Color(0xFFFFACAC);

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Describe what you want to see:',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: accentColor,
      ),
    );
  }
}
