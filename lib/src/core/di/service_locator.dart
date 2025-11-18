import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../data/datasources/local/app_settings_local_data_source.dart';
import '../../data/datasources/local/favorites_local_data_source.dart';
import '../../data/datasources/remote/character_api_service.dart';
import '../../data/models/character_model.dart';
import '../../data/repositories/character_repository_impl.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../domain/repositories/character_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/usecases/get_character_detail_usecase.dart';
import '../../domain/usecases/get_characters_page_usecase.dart';
import '../../domain/usecases/has_completed_onboarding_usecase.dart';
import '../../domain/usecases/get_locale_code_usecase.dart';
import '../../domain/usecases/get_theme_mode_usecase.dart';
import '../../domain/usecases/remove_favorite_usecase.dart';
import '../../domain/usecases/search_characters_usecase.dart';
import '../../domain/usecases/set_onboarding_complete_usecase.dart';
import '../../domain/usecases/set_locale_code_usecase.dart';
import '../../domain/usecases/set_theme_mode_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../../domain/usecases/watch_favorites_usecase.dart';
import '../constants/storage_keys.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  sl
    ..registerLazySingleton<Dio>(() {
      final dio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          requestBody: true,
          responseBody: true,
        ),
      );
      return dio;
    })
    ..registerLazySingleton<CharacterApiService>(
      () => CharacterApiService(sl<Dio>()),
    )
    ..registerLazySingleton<FavoritesLocalDataSource>(
      () => FavoritesLocalDataSource(
        Hive.box<CharacterModel>(StorageKeys.favorites),
      ),
    )
    ..registerLazySingleton<AppSettingsLocalDataSource>(
      () => AppSettingsLocalDataSource(Hive.box(StorageKeys.settings)),
    )
    ..registerLazySingleton<CharacterRepository>(
      () => CharacterRepositoryImpl(
        apiService: sl<CharacterApiService>(),
        favoritesLocalDataSource: sl<FavoritesLocalDataSource>(),
        settingsLocalDataSource: sl<AppSettingsLocalDataSource>(),
      ),
    )
    ..registerLazySingleton<GetCharactersPageUseCase>(
      () => GetCharactersPageUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<GetCharacterDetailUseCase>(
      () => GetCharacterDetailUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<SearchCharactersUseCase>(
      () => SearchCharactersUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<WatchFavoritesUseCase>(
      () => WatchFavoritesUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<ToggleFavoriteUseCase>(
      () => ToggleFavoriteUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<RemoveFavoriteUseCase>(
      () => RemoveFavoriteUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<SetOnboardingCompleteUseCase>(
      () => SetOnboardingCompleteUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<HasCompletedOnboardingUseCase>(
      () => HasCompletedOnboardingUseCase(sl<CharacterRepository>()),
    )
    ..registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(sl<AppSettingsLocalDataSource>()),
    )
    ..registerLazySingleton<GetThemeModeUseCase>(
      () => GetThemeModeUseCase(sl<SettingsRepository>()),
    )
    ..registerLazySingleton<SetThemeModeUseCase>(
      () => SetThemeModeUseCase(sl<SettingsRepository>()),
    )
    ..registerLazySingleton<GetLocaleCodeUseCase>(
      () => GetLocaleCodeUseCase(sl<SettingsRepository>()),
    )
    ..registerLazySingleton<SetLocaleCodeUseCase>(
      () => SetLocaleCodeUseCase(sl<SettingsRepository>()),
    );
}


