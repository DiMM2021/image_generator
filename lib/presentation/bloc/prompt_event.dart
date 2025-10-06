part of 'prompt_bloc.dart';

abstract class PromptEvent extends Equatable {
  const PromptEvent();

  @override
  List<Object?> get props => [];
}

class PromptTextChanged extends PromptEvent {
  final String text;
  const PromptTextChanged(this.text);

  @override
  List<Object?> get props => [text];
}

class PromptGeneratePressed extends PromptEvent {
  final String text;
  const PromptGeneratePressed(this.text);

  @override
  List<Object?> get props => [text];
}

class PromptTryAnother extends PromptEvent {
  const PromptTryAnother();
}

class PromptRetry extends PromptEvent {
  const PromptRetry();
}
