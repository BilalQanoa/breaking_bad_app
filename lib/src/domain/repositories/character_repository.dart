import '../entities/character.dart';
import '../entities/paginated_characters.dart';

abstract class CharacterRepository {
  Future<CharacterPage> fetchCharacters({
    required int page,
    String? query,
    bool forceRefresh = false,
  });

  Future<Character> fetchCharacter(int id);

  Future<List<Character>> searchCharacters(String query);

  Future<void> saveFavorite(Character character);

  Future<void> removeFavorite(int id);

  Future<List<Character>> getFavorites();

  Stream<List<Character>> watchFavorites();

  Future<bool> isFavorite(int id);

  Future<void> setOnboardingComplete();

  Future<bool> hasCompletedOnboarding();
}


