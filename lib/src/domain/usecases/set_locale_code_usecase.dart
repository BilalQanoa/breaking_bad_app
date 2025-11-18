import '../repositories/settings_repository.dart';
import 'usecase.dart';

class SetLocaleCodeUseCase implements UseCase<void, SetLocaleCodeParams> {
  SetLocaleCodeUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<void> call(SetLocaleCodeParams params) {
    return _repository.setLocaleCode(params.localeCode);
  }
}

class SetLocaleCodeParams {
  const SetLocaleCodeParams(this.localeCode);

  final String? localeCode;
}


