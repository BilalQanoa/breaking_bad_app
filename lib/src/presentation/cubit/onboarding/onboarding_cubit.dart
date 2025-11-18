import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/usecases/set_onboarding_complete_usecase.dart';
import '../../../domain/usecases/usecase.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._setOnboardingCompleteUseCase)
      : super(const OnboardingState(pageIndex: 0));

  final SetOnboardingCompleteUseCase _setOnboardingCompleteUseCase;

  void updatePage(int page) {
    emit(state.copyWith(pageIndex: page));
  }

  Future<void> completeOnboarding() async {
    emit(state.copyWith(isSaving: true));
    try {
      await _setOnboardingCompleteUseCase(const NoParams());
      emit(state.copyWith(isSaving: false, completed: true));
    } catch (_) {
      emit(state.copyWith(isSaving: false, error: true));
    }
  }
}


