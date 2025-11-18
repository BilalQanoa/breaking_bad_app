import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../models/character_model.dart';
import '../../models/paginated_characters_model.dart';

part 'character_api_service.g.dart';

@RestApi(baseUrl: 'https://rickandmortyapi.com/api/')
abstract class CharacterApiService {
  factory CharacterApiService(Dio dio, {String baseUrl}) =
      _CharacterApiService;

  @GET('character')
  Future<PaginatedCharactersResponse> getCharacters({
    @Query('page') required int page,
    @Query('name') String? query,
  });

  @GET('character/{id}')
  Future<CharacterModel> getCharacter(@Path('id') int id);
}


