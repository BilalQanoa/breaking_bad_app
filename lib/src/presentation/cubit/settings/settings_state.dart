part of 'settings_cubit.dart';

enum SettingsStatus { initial, loading, ready }

const _kNoLocaleChange = Object();
const _kNoLocaleCodeChange = Object();

class SettingsState extends Equatable {
  const SettingsState({
    this.status = SettingsStatus.initial,
    this.appThemeMode = AppThemeMode.system,
    this.themeMode = ThemeMode.system,
    this.locale,
    this.localeCode,
  });

  final SettingsStatus status;
  final AppThemeMode appThemeMode;
  final ThemeMode themeMode;
  final Locale? locale;
  final String? localeCode;

  SettingsState copyWith({
    SettingsStatus? status,
    AppThemeMode? appThemeMode,
    ThemeMode? themeMode,
    Object? locale = _kNoLocaleChange,
    Object? localeCode = _kNoLocaleCodeChange,
  }) {
    return SettingsState(
      status: status ?? this.status,
      appThemeMode: appThemeMode ?? this.appThemeMode,
      themeMode: themeMode ?? this.themeMode,
      locale: identical(locale, _kNoLocaleChange)
          ? this.locale
          : locale as Locale?,
      localeCode: identical(localeCode, _kNoLocaleCodeChange)
          ? this.localeCode
          : localeCode as String?,
    );
  }

  @override
  List<Object?> get props => [
        status,
        appThemeMode,
        themeMode,
        locale,
        localeCode,
      ];
}


