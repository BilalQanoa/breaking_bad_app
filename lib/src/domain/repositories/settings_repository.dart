import '../entities/app_theme_mode.dart';

abstract class SettingsRepository {
  Future<AppThemeMode> getThemeMode();

  Future<void> setThemeMode(AppThemeMode mode);

  Future<String?> getLocaleCode();

  Future<void> setLocaleCode(String? localeCode);
}

