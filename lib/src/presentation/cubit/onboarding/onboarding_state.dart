part of 'onboarding_cubit.dart';

class OnboardingState extends Equatable {
  const OnboardingState({
    required this.pageIndex,
    this.isSaving = false,
    this.completed = false,
    this.error = false,
  });

  final int pageIndex;
  final bool isSaving;
  final bool completed;
  final bool error;

  OnboardingState copyWith({
    int? pageIndex,
    bool? isSaving,
    bool? completed,
    bool? error,
  }) {
    return OnboardingState(
      pageIndex: pageIndex ?? this.pageIndex,
      isSaving: isSaving ?? this.isSaving,
      completed: completed ?? this.completed,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [pageIndex, isSaving, completed, error];
}


