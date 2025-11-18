// ignore_for_file: must_be_immutable

import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/character.dart';
import 'location_model.dart';

part 'character_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable(explicitToJson: true)
class CharacterModel extends Character with HiveObjectMixin {
  CharacterModel({
    required this.characterId,
    required this.characterName,
    required this.characterStatus,
    required this.characterSpecies,
    required this.characterType,
    required this.characterGender,
    required this.characterImage,
    required this.characterOrigin,
    required this.characterLocation,
    required this.characterEpisode,
    required this.characterCreated,
  }) : super(
          id: characterId,
          name: characterName,
          status: characterStatus,
          species: characterSpecies,
          type: characterType,
          gender: characterGender,
          image: characterImage,
          origin: characterOrigin,
          location: characterLocation,
          episode: characterEpisode,
          created: characterCreated,
        );

  @HiveField(0)
  @JsonKey(name: 'id')
  final int characterId;

  @HiveField(1)
  @JsonKey(name: 'name')
  final String characterName;

  @HiveField(2)
  @JsonKey(name: 'status')
  final String characterStatus;

  @HiveField(3)
  @JsonKey(name: 'species')
  final String characterSpecies;

  @HiveField(4)
  @JsonKey(name: 'type')
  final String characterType;

  @HiveField(5)
  @JsonKey(name: 'gender')
  final String characterGender;

  @HiveField(6)
  @JsonKey(name: 'image')
  final String characterImage;

  @HiveField(7)
  @JsonKey(name: 'origin')
  final CharacterLocationModel characterOrigin;

  @HiveField(8)
  @JsonKey(name: 'location')
  final CharacterLocationModel characterLocation;

  @HiveField(9)
  @JsonKey(name: 'episode')
  final List<String> characterEpisode;

  @HiveField(10)
  @JsonKey(name: 'created')
  final DateTime characterCreated;

  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);

  Map<String, dynamic> toJson() => _$CharacterModelToJson(this);

  factory CharacterModel.fromEntity(Character character) => CharacterModel(
        characterId: character.id,
        characterName: character.name,
        characterStatus: character.status,
        characterSpecies: character.species,
        characterType: character.type,
        characterGender: character.gender,
        characterImage: character.image,
        characterOrigin:
            CharacterLocationModel.fromEntity(character.origin),
        characterLocation:
            CharacterLocationModel.fromEntity(character.location),
        characterEpisode: List<String>.from(character.episode),
        characterCreated: character.created,
      );

  Character toEntity() => Character(
        id: characterId,
        name: characterName,
        status: characterStatus,
        species: characterSpecies,
        type: characterType,
        gender: characterGender,
        image: characterImage,
        origin: characterOrigin,
        location: characterLocation,
        episode: List<String>.from(characterEpisode),
        created: characterCreated,
      );
}


