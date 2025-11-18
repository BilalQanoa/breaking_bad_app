import '../repositories/character_repository.dart';
import 'usecase.dart';

class HasCompletedOnboardingUseCase
    implements UseCase<bool, NoParams> {
  HasCompletedOnboardingUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Future<bool> call(NoParams params) {
    return _repository.hasCompletedOnboarding();
  }
}


