import '../entities/character.dart';
import '../repositories/character_repository.dart';
import 'usecase.dart';

class ToggleFavoriteUseCase
    implements UseCase<void, ToggleFavoriteParams> {
  ToggleFavoriteUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Future<void> call(ToggleFavoriteParams params) async {
    final isFavorite = await _repository.isFavorite(params.character.id);
    if (isFavorite) {
      await _repository.removeFavorite(params.character.id);
    } else {
      await _repository.saveFavorite(params.character);
    }
  }
}

class ToggleFavoriteParams {
  const ToggleFavoriteParams(this.character);

  final Character character;
}


