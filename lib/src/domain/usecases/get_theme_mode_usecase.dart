import '../entities/app_theme_mode.dart';
import '../repositories/settings_repository.dart';
import 'usecase.dart';

class GetThemeModeUseCase implements UseCase<AppThemeMode, NoParams> {
  GetThemeModeUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<AppThemeMode> call(NoParams params) {
    return _repository.getThemeMode();
  }
}


