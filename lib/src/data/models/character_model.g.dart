// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CharacterModelAdapter extends TypeAdapter<CharacterModel> {
  @override
  final int typeId = 0;

  @override
  CharacterModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CharacterModel(
      characterId: fields[0] as int,
      characterName: fields[1] as String,
      characterStatus: fields[2] as String,
      characterSpecies: fields[3] as String,
      characterType: fields[4] as String,
      characterGender: fields[5] as String,
      characterImage: fields[6] as String,
      characterOrigin: fields[7] as CharacterLocationModel,
      characterLocation: fields[8] as CharacterLocationModel,
      characterEpisode: (fields[9] as List).cast<String>(),
      characterCreated: fields[10] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, CharacterModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.characterId)
      ..writeByte(1)
      ..write(obj.characterName)
      ..writeByte(2)
      ..write(obj.characterStatus)
      ..writeByte(3)
      ..write(obj.characterSpecies)
      ..writeByte(4)
      ..write(obj.characterType)
      ..writeByte(5)
      ..write(obj.characterGender)
      ..writeByte(6)
      ..write(obj.characterImage)
      ..writeByte(7)
      ..write(obj.characterOrigin)
      ..writeByte(8)
      ..write(obj.characterLocation)
      ..writeByte(9)
      ..write(obj.characterEpisode)
      ..writeByte(10)
      ..write(obj.characterCreated);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CharacterModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CharacterModel _$CharacterModelFromJson(Map<String, dynamic> json) =>
    CharacterModel(
      characterId: (json['id'] as num).toInt(),
      characterName: json['name'] as String,
      characterStatus: json['status'] as String,
      characterSpecies: json['species'] as String,
      characterType: json['type'] as String,
      characterGender: json['gender'] as String,
      characterImage: json['image'] as String,
      characterOrigin: CharacterLocationModel.fromJson(
          json['origin'] as Map<String, dynamic>),
      characterLocation: CharacterLocationModel.fromJson(
          json['location'] as Map<String, dynamic>),
      characterEpisode:
          (json['episode'] as List<dynamic>).map((e) => e as String).toList(),
      characterCreated: DateTime.parse(json['created'] as String),
    );

Map<String, dynamic> _$CharacterModelToJson(CharacterModel instance) =>
    <String, dynamic>{
      'id': instance.characterId,
      'name': instance.characterName,
      'status': instance.characterStatus,
      'species': instance.characterSpecies,
      'type': instance.characterType,
      'gender': instance.characterGender,
      'image': instance.characterImage,
      'origin': instance.characterOrigin.toJson(),
      'location': instance.characterLocation.toJson(),
      'episode': instance.characterEpisode,
      'created': instance.characterCreated.toIso8601String(),
    };
