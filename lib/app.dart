import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_generator/presentation/bloc/prompt_bloc.dart';
import 'package:image_generator/presentation/pages/home/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Prompt Generator',
      home: BlocProvider(create: (_) => PromptBloc(), child: const HomePage()),
    );
  }
}
