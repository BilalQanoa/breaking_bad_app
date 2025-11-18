import '../entities/app_theme_mode.dart';
import '../repositories/settings_repository.dart';
import 'usecase.dart';

class SetThemeModeUseCase implements UseCase<void, SetThemeModeParams> {
  SetThemeModeUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<void> call(SetThemeModeParams params) {
    return _repository.setThemeMode(params.mode);
  }
}

class SetThemeModeParams {
  const SetThemeModeParams(this.mode);

  final AppThemeMode mode;
}


