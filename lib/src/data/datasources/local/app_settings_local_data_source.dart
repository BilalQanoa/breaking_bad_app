import 'package:hive/hive.dart';

class AppSettingsLocalDataSource {
  AppSettingsLocalDataSource(this._settingsBox);

  static const _onboardingKey = 'onboarding_complete';
  static const _themeModeKey = 'theme_mode';
  static const _localeKey = 'locale_code';

  final Box _settingsBox;

  Future<void> setOnboardingComplete() async {
    await _settingsBox.put(_onboardingKey, true);
  }

  Future<bool> hasCompletedOnboarding() async {
    return _settingsBox.get(_onboardingKey, defaultValue: false) as bool;
  }

  Future<void> saveThemeMode(String modeKey) async {
    await _settingsBox.put(_themeModeKey, modeKey);
  }

  String? loadThemeMode() {
    final value = _settingsBox.get(_themeModeKey);
    return value is String ? value : null;
  }

  Future<void> saveLocaleCode(String? localeCode) async {
    if (localeCode == null) {
      await _settingsBox.delete(_localeKey);
    } else {
      await _settingsBox.put(_localeKey, localeCode);
    }
  }

  String? loadLocaleCode() {
    final value = _settingsBox.get(_localeKey);
    return value is String ? value : null;
  }
}


