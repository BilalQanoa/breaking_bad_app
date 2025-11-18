import '../repositories/character_repository.dart';
import 'usecase.dart';

class SetOnboardingCompleteUseCase
    implements UseCase<void, NoParams> {
  SetOnboardingCompleteUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Future<void> call(NoParams params) {
    return _repository.setOnboardingComplete();
  }
}


