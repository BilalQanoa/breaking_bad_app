import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_breaking/l10n/app_localizations.dart';

import 'core/di/service_locator.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'domain/usecases/get_locale_code_usecase.dart';
import 'domain/usecases/get_theme_mode_usecase.dart';
import 'domain/usecases/remove_favorite_usecase.dart';
import 'domain/usecases/set_locale_code_usecase.dart';
import 'domain/usecases/set_theme_mode_usecase.dart';
import 'domain/usecases/toggle_favorite_usecase.dart';
import 'domain/usecases/watch_favorites_usecase.dart';
import 'presentation/bloc/favorites/favorites_bloc.dart';
import 'presentation/cubit/settings/settings_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  static final _router = AppRouter().router;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SettingsCubit(
            getThemeModeUseCase: sl<GetThemeModeUseCase>(),
            setThemeModeUseCase: sl<SetThemeModeUseCase>(),
            getLocaleCodeUseCase: sl<GetLocaleCodeUseCase>(),
            setLocaleCodeUseCase: sl<SetLocaleCodeUseCase>(),
          )..loadSettings(),
        ),
        BlocProvider(
          create: (_) => FavoritesBloc(
            watchFavoritesUseCase: sl<WatchFavoritesUseCase>(),
            toggleFavoriteUseCase: sl<ToggleFavoriteUseCase>(),
            removeFavoriteUseCase: sl<RemoveFavoriteUseCase>(),
          )..add(const FavoritesSubscriptionRequested()),
        ),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routerConfig: _router,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: settingsState.themeMode,
            locale: settingsState.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)?.appTitle ?? 'Rick & Morty',
          );
        },
      ),
    );
  }
}


