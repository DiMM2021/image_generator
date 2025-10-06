import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_generator/data/mock_api.dart';

part 'prompt_event.dart';
part 'prompt_state.dart';

class PromptBloc extends Bloc<PromptEvent, PromptState> {
  PromptBloc() : super(const PromptState.initial()) {
    on<PromptTextChanged>(_onTextChanged);
    on<PromptGeneratePressed>(_onGeneratePressed);
    on<PromptTryAnother>(_onTryAnother);
    on<PromptRetry>(_onRetry);
  }

  void _onTextChanged(PromptTextChanged event, Emitter<PromptState> emit) {
    final hasText = event.text.trim().isNotEmpty;
    emit(
      state.copyWith(
        text: event.text,
        isButtonEnabled: hasText,
        status: PromptStatus.initial,
        errorMessage: null,
      ),
    );
  }

  Future<void> _onGeneratePressed(
    PromptGeneratePressed event,
    Emitter<PromptState> emit,
  ) async {
    emit(state.copyWith(status: PromptStatus.loading));

    try {
      final resultUrl = await generate(event.text);
      emit(
        state.copyWith(
          status: PromptStatus.success,
          errorMessage: null,
          text: resultUrl,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: PromptStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onTryAnother(
    PromptTryAnother event,
    Emitter<PromptState> emit,
  ) async {
    emit(state.copyWith(status: PromptStatus.loading));
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(status: PromptStatus.success));
  }

  Future<void> _onRetry(PromptRetry event, Emitter<PromptState> emit) async {
    emit(state.copyWith(status: PromptStatus.loading));
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(status: PromptStatus.success));
  }
}
