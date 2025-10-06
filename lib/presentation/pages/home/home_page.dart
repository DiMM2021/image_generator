import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_generator/presentation/bloc/prompt_bloc.dart';
import 'package:image_generator/presentation/pages/result/result_page.dart';
import 'package:image_generator/presentation/pages/home/widgets/generate_button.dart';
import 'package:image_generator/presentation/pages/home/widgets/home_header.dart';
import 'package:image_generator/presentation/pages/home/widgets/home_input_field.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const accentColor = Color(0xFFFFACAC);
  static const backgroundColor = Color(0xFFFFF8F8);
  static const textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PromptBloc>();
    final controller = TextEditingController();

    controller.addListener(() {
      bloc.add(PromptTextChanged(controller.text));
    });

    return CupertinoPageScaffold(
      backgroundColor: backgroundColor,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: CupertinoColors.white,
        border: null,
        middle: Text(
          'Prompt',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 22.0,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<PromptBloc, PromptState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  const HomeHeader(),
                  const SizedBox(height: 14),
                  HomeInputField(controller: controller),
                  const SizedBox(height: 28),
                  GenerateButton(
                    enabled: state.isButtonEnabled,
                    onPressed: () {
                      bloc.add(PromptGeneratePressed(state.text));
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) => BlocProvider.value(
                            value: bloc,
                            child: const ResultPage(),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
