import 'package:equatable/equatable.dart';

import '../entities/character.dart';
import '../repositories/character_repository.dart';
import 'usecase.dart';

class SearchCharactersUseCase
    implements UseCase<List<Character>, SearchCharactersParams> {
  SearchCharactersUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Future<List<Character>> call(SearchCharactersParams params) {
    return _repository.searchCharacters(params.query);
  }
}

class SearchCharactersParams extends Equatable {
  const SearchCharactersParams(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}


