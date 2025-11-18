// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CharacterLocationModelAdapter
    extends TypeAdapter<CharacterLocationModel> {
  @override
  final int typeId = 1;

  @override
  CharacterLocationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CharacterLocationModel(
      locationName: fields[0] as String,
      locationUrl: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CharacterLocationModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.locationName)
      ..writeByte(1)
      ..write(obj.locationUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CharacterLocationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CharacterLocationModel _$CharacterLocationModelFromJson(
        Map<String, dynamic> json) =>
    CharacterLocationModel(
      locationName: json['name'] as String,
      locationUrl: json['url'] as String,
    );

Map<String, dynamic> _$CharacterLocationModelToJson(
        CharacterLocationModel instance) =>
    <String, dynamic>{
      'name': instance.locationName,
      'url': instance.locationUrl,
    };
