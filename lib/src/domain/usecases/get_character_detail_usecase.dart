import '../entities/character.dart';
import '../repositories/character_repository.dart';
import 'usecase.dart';

class GetCharacterDetailUseCase
    implements UseCase<Character, GetCharacterDetailParams> {
  GetCharacterDetailUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Future<Character> call(GetCharacterDetailParams params) {
    return _repository.fetchCharacter(params.id);
  }
}

class GetCharacterDetailParams {
  const GetCharacterDetailParams(this.id);

  final int id;
}


