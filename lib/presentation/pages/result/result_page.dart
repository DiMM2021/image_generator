import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_generator/presentation/bloc/prompt_bloc.dart';
import 'package:image_generator/presentation/pages/result/widgets/result_action_buttons.dart';
import 'package:image_generator/presentation/pages/result/widgets/result_error_view.dart';
import 'package:image_generator/presentation/pages/result/widgets/result_image_view.dart';
import 'package:image_generator/presentation/pages/result/widgets/result_loading_view.dart';
import 'package:image_generator/presentation/pages/result/widgets/result_prompt_text.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  static const accentColor = Color(0xFFFFACAC);
  static const backgroundColor = Color(0xFFFFF8F8);
  static const textColor = Color(0xFF3A3A3A);

  @override
  Widget build(BuildContext context) {
    final promptText = context.select((PromptBloc bloc) => bloc.state.text);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: (details) {
        if (details.delta.dx > 10) {
          Navigator.pop(context);
        }
      },
      child: CupertinoTheme(
        data: const CupertinoThemeData(primaryColor: accentColor),
        child: CupertinoPageScaffold(
          backgroundColor: backgroundColor,
          navigationBar: const CupertinoNavigationBar(
            backgroundColor: CupertinoColors.white,
            border: null,
            middle: Text(
              'Result',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: 22.0,
              ),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: BlocBuilder<PromptBloc, PromptState>(
                builder: (context, state) {
                  switch (state.status) {
                    case PromptStatus.loading:
                      return const ResultLoadingView();

                    case PromptStatus.success:
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 20),
                          ResultPromptText(promptText: promptText),
                          const SizedBox(height: 40),
                          const Expanded(child: ResultImageView()),
                          const SizedBox(height: 40),
                          ResultActionButtons(
                            onTryAnother: () {
                              context.read<PromptBloc>().add(
                                const PromptTryAnother(),
                              );
                            },
                            onNewPrompt: () => Navigator.pop(context),
                          ),
                        ],
                      );

                    case PromptStatus.error:
                      return ResultErrorView(
                        message: state.errorMessage ?? 'Something went wrong',
                        onRetry: () {
                          context.read<PromptBloc>().add(const PromptRetry());
                        },
                      );

                    default:
                      return const ResultLoadingView();
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
