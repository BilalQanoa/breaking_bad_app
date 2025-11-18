import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/usecases/has_completed_onboarding_usecase.dart';
import '../../../domain/usecases/usecase.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this._hasCompletedOnboardingUseCase)
      : super(const SplashState.loading());

  final HasCompletedOnboardingUseCase _hasCompletedOnboardingUseCase;

  Future<void> checkOnboarding() async {
    try {
      final completed =
          await _hasCompletedOnboardingUseCase(const NoParams());
      if (completed) {
        emit(const SplashState.showHome());
      } else {
        emit(const SplashState.showOnboarding());
      }
    } catch (_) {
      emit(const SplashState.failure());
    }
  }
}


