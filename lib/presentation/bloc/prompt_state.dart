part of 'prompt_bloc.dart';

enum PromptStatus { initial, loading, success, error }

class PromptState extends Equatable {
  final String text;
  final bool isButtonEnabled;
  final PromptStatus status;
  final String? errorMessage;

  const PromptState({
    required this.text,
    required this.isButtonEnabled,
    required this.status,
    this.errorMessage,
  });

  const PromptState.initial()
    : text = '',
      isButtonEnabled = false,
      status = PromptStatus.initial,
      errorMessage = null;

  PromptState copyWith({
    String? text,
    bool? isButtonEnabled,
    PromptStatus? status,
    String? errorMessage,
  }) {
    return PromptState(
      text: text ?? this.text,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [text, isButtonEnabled, status, errorMessage];
}
