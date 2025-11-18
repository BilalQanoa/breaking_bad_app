import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/character.dart';
import '../../domain/usecases/get_character_detail_usecase.dart';
import '../../domain/usecases/get_characters_page_usecase.dart';
import '../../domain/usecases/has_completed_onboarding_usecase.dart';
import '../../domain/usecases/search_characters_usecase.dart';
import '../../domain/usecases/set_onboarding_complete_usecase.dart';
import '../../presentation/bloc/character_detail/character_detail_bloc.dart';
import '../../presentation/bloc/character_list/character_list_bloc.dart';
import '../../presentation/cubit/onboarding/onboarding_cubit.dart';
import '../../presentation/cubit/search/search_cubit.dart';
import '../../presentation/cubit/splash/splash_cubit.dart';
import '../../presentation/screens/details/character_details_screen.dart';
import '../../presentation/screens/favorites/favorites_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../di/service_locator.dart';

class AppRoutePath {
  AppRoutePath._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const favorites = '/favorites';
  static const detail = '/details/:id';
  static const characterDeepLink = '/character/:id';

  static String detailWithId(int id) => '/details/$id';
  static String deepLinkForCharacter(int id) => 'myapp://character/$id';
}

class AppRouter {
  AppRouter();

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutePath.splash,
    redirect: (context, state) {
      final uri = state.uri;
      if (uri.scheme == 'myapp' && uri.host == 'character') {
        final idSegment = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
        if (idSegment != null) {
          return AppRoutePath.detailWithId(int.tryParse(idSegment) ?? 0);
        }
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutePath.splash,
        builder: (context, state) => BlocProvider(
          create: (_) =>
              SplashCubit(sl<HasCompletedOnboardingUseCase>())
            ..checkOnboarding(),
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutePath.onboarding,
        builder: (context, state) => BlocProvider(
          create: (_) => OnboardingCubit(
            sl<SetOnboardingCompleteUseCase>(),
          ),
          child: const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutePath.home,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => CharacterListBloc(
                sl<GetCharactersPageUseCase>(),
              )
                ..add(const CharacterListStarted()),
            ),
            BlocProvider(
              create: (_) => SearchCubit(
                sl<SearchCharactersUseCase>(),
              ),
            ),
          ],
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutePath.favorites,
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: AppRoutePath.detail,
        builder: (context, state) => _buildDetailScreen(state),
      ),
      GoRoute(
        path: AppRoutePath.characterDeepLink,
        builder: (context, state) => _buildDetailScreen(state),
      ),
    ],
  );

  Widget _buildDetailScreen(GoRouterState state) {
    final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
    final extra = state.extra;
    final character = extra is Character ? extra : null;
    return BlocProvider(
      create: (_) => CharacterDetailBloc(
        sl<GetCharacterDetailUseCase>(),
      )..add(
          CharacterDetailRequested(
            id: id,
            initialCharacter: character,
          ),
        ),
      child: CharacterDetailsScreen(
        characterId: id,
        initialCharacter: character,
      ),
    );
  }
}


