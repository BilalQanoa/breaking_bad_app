import '../entities/character.dart';
import '../repositories/character_repository.dart';
import 'usecase.dart';

class WatchFavoritesUseCase
    implements StreamUseCase<List<Character>, NoParams> {
  WatchFavoritesUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Stream<List<Character>> call(NoParams params) {
    return _repository.watchFavorites();
  }
}


