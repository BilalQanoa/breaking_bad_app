// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rick & Morty';

  @override
  String get splashTitle => 'Rick & Morty';

  @override
  String get onboardingSlide1Title => 'Explore the Multiverse';

  @override
  String get onboardingSlide1Body =>
      'Browse every Rick and Morty character with fast infinite scrolling.';

  @override
  String get onboardingSlide2Title => 'Search Instantly';

  @override
  String get onboardingSlide2Body =>
      'Use the adaptive search bar to find characters in real time.';

  @override
  String get onboardingSlide3Title => 'Save Favorites';

  @override
  String get onboardingSlide3Body =>
      'Keep your favorite characters synced locally across sessions.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get homeTitle => 'Characters';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get searchHint => 'Search characters';

  @override
  String get charactersEmptyMessage =>
      'Characters will appear soon. Pull to refresh.';

  @override
  String searchEmptyMessage(String query) {
    return 'No characters match “$query”. Try another name.';
  }

  @override
  String get retry => 'Retry';

  @override
  String get favoritesButtonLabel => 'Favorites';

  @override
  String get favoritesEmptyMessage => 'No favorites yet';

  @override
  String get browseCharacters => 'Browse characters';

  @override
  String get detailsStatus => 'Status';

  @override
  String get detailsSpecies => 'Species';

  @override
  String get detailsGender => 'Gender';

  @override
  String get detailsOrigin => 'Origin';

  @override
  String get detailsLocation => 'Location';

  @override
  String get detailsEpisodes => 'Episodes';

  @override
  String get detailsAddFavorite => 'Add to Favorites';

  @override
  String get detailsRemoveFavorite => 'Remove Favorite';

  @override
  String get detailsShareTooltip => 'Share character';

  @override
  String shareCharacter(String name, String link) {
    return 'Check out $name on Rick & Morty: $link';
  }

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get searchClearAction => 'Clear search';

  @override
  String get drawerTitle => 'Preferences';

  @override
  String get drawerTheme => 'Theme';

  @override
  String get drawerThemeSystem => 'System default';

  @override
  String get drawerThemeLight => 'Light';

  @override
  String get drawerThemeDark => 'Dark';

  @override
  String get drawerLanguage => 'Language';

  @override
  String get drawerLanguageSystem => 'Match system';

  @override
  String get drawerLanguageEnglish => 'English';

  @override
  String get drawerLanguageArabic => 'Arabic';

  @override
  String get drawerDescription => 'Personalize your experience';

  @override
  String get favoritesRemoveTooltip => 'Remove from favorites';

  @override
  String get homeSearchLoading => 'Searching…';
}
