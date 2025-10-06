import 'package:flutter/cupertino.dart';

class ResultLoadingView extends StatelessWidget {
  const ResultLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CupertinoActivityIndicator(radius: 18));
  }
}
