import '../../domain/entities/app_theme_mode.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/local/app_settings_local_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._localDataSource);

  final AppSettingsLocalDataSource _localDataSource;

  @override
  Future<AppThemeMode> getThemeMode() async {
    final key = _localDataSource.loadThemeMode();
    return AppThemeModeMapper.fromKey(key);
  }

  @override
  Future<void> setThemeMode(AppThemeMode mode) {
    return _localDataSource.saveThemeMode(mode.storageKey);
  }

  @override
  Future<String?> getLocaleCode() async {
    return _localDataSource.loadLocaleCode();
  }

  @override
  Future<void> setLocaleCode(String? localeCode) {
    return _localDataSource.saveLocaleCode(localeCode);
  }
}


