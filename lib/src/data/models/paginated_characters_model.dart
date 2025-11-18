import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/paginated_characters.dart';
import 'character_model.dart';

part 'paginated_characters_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PaginatedCharactersResponse {
  PaginatedCharactersResponse({
    required this.info,
    required this.results,
  });

  final PaginationInfo info;
  final List<CharacterModel> results;

  factory PaginatedCharactersResponse.fromJson(Map<String, dynamic> json) =>
      _$PaginatedCharactersResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PaginatedCharactersResponseToJson(this);

  CharacterPage toPage(int page) => CharacterPage(
        characters: results.map((character) => character.toEntity()).toList(),
        page: page,
        hasMore: info.next != null && info.next!.isNotEmpty,
      );
}

@JsonSerializable()
class PaginationInfo {
  PaginationInfo({
    required this.count,
    required this.pages,
    required this.next,
    required this.prev,
  });

  final int count;
  final int pages;
  final String? next;
  final String? prev;

  factory PaginationInfo.fromJson(Map<String, dynamic> json) =>
      _$PaginationInfoFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationInfoToJson(this);
}


