
import 'package:flutter_breaking/core/utils/app_constants.dart';
import 'package:flutter_breaking/featuer/all_characters/presentation/views/all_characters_views.dart';
import 'package:flutter_breaking/featuer/details_character/presentation/views/details_character_view.dart';
import 'package:go_router/go_router.dart';

class AppRouter {}


final router = GoRouter(
    routes: [
      GoRoute(
          path: AppConstants.kAllCharactersView,
        builder: (context, state) => AllCategoriesViews(),
      ),

      GoRoute(
          path: AppConstants.kDetailsCharacterView,
        builder: (context, state) => DetailsCharacterView(),
      ),
    ],
);