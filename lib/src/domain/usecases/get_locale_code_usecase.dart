import '../repositories/settings_repository.dart';
import 'usecase.dart';

class GetLocaleCodeUseCase implements UseCase<String?, NoParams> {
  GetLocaleCodeUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<String?> call(NoParams params) {
    return _repository.getLocaleCode();
  }
}


