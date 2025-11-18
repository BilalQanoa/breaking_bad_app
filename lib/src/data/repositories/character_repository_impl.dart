import '../../domain/entities/character.dart';
import '../../domain/entities/paginated_characters.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/local/app_settings_local_data_source.dart';
import '../datasources/local/favorites_local_data_source.dart';
import '../datasources/remote/character_api_service.dart';
import '../models/character_model.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  CharacterRepositoryImpl({
    required CharacterApiService apiService,
    required FavoritesLocalDataSource favoritesLocalDataSource,
    required AppSettingsLocalDataSource settingsLocalDataSource,
  })  : _apiService = apiService,
        _favoritesLocalDataSource = favoritesLocalDataSource,
        _settingsLocalDataSource = settingsLocalDataSource;

  final CharacterApiService _apiService;
  final FavoritesLocalDataSource _favoritesLocalDataSource;
  final AppSettingsLocalDataSource _settingsLocalDataSource;
  final _pageCache = <String, CharacterPage>{};
  final _searchCache = <String, List<Character>>{};

  String _cacheKey(int page, String? query) =>
      'page:$page|query:${query?.toLowerCase().trim() ?? 'all'}';

  String _searchKey(String query) => query.toLowerCase().trim();

  @override
  Future<CharacterPage> fetchCharacters({
    required int page,
    String? query,
    bool forceRefresh = false,
  }) async {
    final key = _cacheKey(page, query);
    if (!forceRefresh && _pageCache.containsKey(key)) {
      return _pageCache[key]!;
    }
    final response =
        await _apiService.getCharacters(page: page, query: query);
    final pageData = response.toPage(page);
    _pageCache[key] = pageData;
    return pageData;
  }

  @override
  Future<Character> fetchCharacter(int id) async {
    final character = await _apiService.getCharacter(id);
    return character.toEntity();
  }

  @override
  Future<List<Character>> searchCharacters(String query) async {
    final key = _searchKey(query);
    if (_searchCache.containsKey(key)) {
      return _searchCache[key]!;
    }
    final response = await _apiService.getCharacters(page: 1, query: query);
    final results = response.results.map((result) => result.toEntity()).toList();
    _searchCache[key] = results;
    return results;
  }

  @override
  Future<void> removeFavorite(int id) {
    return _favoritesLocalDataSource.removeFavorite(id);
  }

  @override
  Future<void> saveFavorite(Character character) {
    final model = CharacterModel.fromEntity(character);
    return _favoritesLocalDataSource.saveFavorite(model);
  }

  @override
  Future<List<Character>> getFavorites() async {
    return _favoritesLocalDataSource
        .getFavorites()
        .map((model) => model.toEntity())
        .toList();
  }

  @override
  Stream<List<Character>> watchFavorites() {
    return _favoritesLocalDataSource
        .watchFavorites()
        .map((models) => models.map((model) => model.toEntity()).toList());
  }

  @override
  Future<bool> isFavorite(int id) {
    return _favoritesLocalDataSource.isFavorite(id);
  }

  @override
  Future<void> setOnboardingComplete() {
    return _settingsLocalDataSource.setOnboardingComplete();
  }

  @override
  Future<bool> hasCompletedOnboarding() {
    return _settingsLocalDataSource.hasCompletedOnboarding();
  }
}


