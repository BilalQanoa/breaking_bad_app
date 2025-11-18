import '../repositories/character_repository.dart';
import 'usecase.dart';

class RemoveFavoriteUseCase implements UseCase<void, RemoveFavoriteParams> {
  RemoveFavoriteUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Future<void> call(RemoveFavoriteParams params) {
    return _repository.removeFavorite(params.id);
  }
}

class RemoveFavoriteParams {
  const RemoveFavoriteParams(this.id);

  final int id;
}


