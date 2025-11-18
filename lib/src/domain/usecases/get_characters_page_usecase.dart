import 'package:equatable/equatable.dart';

import '../entities/paginated_characters.dart';
import '../repositories/character_repository.dart';
import 'usecase.dart';

class GetCharactersPageUseCase
    implements UseCase<CharacterPage, GetCharactersPageParams> {
  GetCharactersPageUseCase(this._repository);

  final CharacterRepository _repository;

  @override
  Future<CharacterPage> call(GetCharactersPageParams params) {
    return _repository.fetchCharacters(
      page: params.page,
      query: params.query,
      forceRefresh: params.forceRefresh,
    );
  }
}

class GetCharactersPageParams extends Equatable {
  const GetCharactersPageParams({
    required this.page,
    this.query,
    this.forceRefresh = false,
  });

  final int page;
  final String? query;
  final bool forceRefresh;

  @override
  List<Object?> get props => [page, query, forceRefresh];
}


