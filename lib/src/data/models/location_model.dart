import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/location.dart';

part 'location_model.g.dart';

@HiveType(typeId: 1)
@JsonSerializable()
class CharacterLocationModel extends CharacterLocation {
  const CharacterLocationModel({
    required this.locationName,
    required this.locationUrl,
  }) : super(
          name: locationName,
          url: locationUrl,
        );

  @HiveField(0)
  @JsonKey(name: 'name')
  final String locationName;

  @HiveField(1)
  @JsonKey(name: 'url')
  final String locationUrl;

  factory CharacterLocationModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterLocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$CharacterLocationModelToJson(this);

  factory CharacterLocationModel.fromEntity(CharacterLocation location) =>
      CharacterLocationModel(
        locationName: location.name,
        locationUrl: location.url,
      );
}


