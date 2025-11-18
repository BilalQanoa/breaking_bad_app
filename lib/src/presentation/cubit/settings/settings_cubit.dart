import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/app_theme_mode.dart';
import '../../../domain/usecases/get_locale_code_usecase.dart';
import '../../../domain/usecases/get_theme_mode_usecase.dart';
import '../../../domain/usecases/set_locale_code_usecase.dart';
import '../../../domain/usecases/set_theme_mode_usecase.dart';
import '../../../domain/usecases/usecase.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({
    required GetThemeModeUseCase getThemeModeUseCase,
    required SetThemeModeUseCase setThemeModeUseCase,
    required GetLocaleCodeUseCase getLocaleCodeUseCase,
    required SetLocaleCodeUseCase setLocaleCodeUseCase,
  })  : _getThemeModeUseCase = getThemeModeUseCase,
        _setThemeModeUseCase = setThemeModeUseCase,
        _getLocaleCodeUseCase = getLocaleCodeUseCase,
        _setLocaleCodeUseCase = setLocaleCodeUseCase,
        super(const SettingsState());

  final GetThemeModeUseCase _getThemeModeUseCase;
  final SetThemeModeUseCase _setThemeModeUseCase;
  final GetLocaleCodeUseCase _getLocaleCodeUseCase;
  final SetLocaleCodeUseCase _setLocaleCodeUseCase;

  Future<void> loadSettings() async {
    emit(state.copyWith(status: SettingsStatus.loading));
    final theme = await _getThemeModeUseCase(const NoParams());
    final localeCode = await _getLocaleCodeUseCase(const NoParams());
    emit(
      state.copyWith(
        status: SettingsStatus.ready,
        appThemeMode: theme,
        themeMode: _mapThemeMode(theme),
        localeCode: localeCode,
        locale: _mapLocale(localeCode),
      ),
    );
  }

  Future<void> changeTheme(AppThemeMode mode) async {
    emit(
      state.copyWith(
        appThemeMode: mode,
        themeMode: _mapThemeMode(mode),
      ),
    );
    await _setThemeModeUseCase(SetThemeModeParams(mode));
  }

  Future<void> changeLanguage(String? code) async {
    emit(
      state.copyWith(
        locale: _mapLocale(code),
        localeCode: code,
      ),
    );
    await _setLocaleCodeUseCase(SetLocaleCodeParams(code));
  }

  ThemeMode _mapThemeMode(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }

  Locale? _mapLocale(String? code) {
    if (code == null || code.isEmpty) {
      return null;
    }
    return Locale(code);
  }
}


