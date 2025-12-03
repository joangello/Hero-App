// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CharacterEntry _$CharacterEntryFromJson(Map<String, dynamic> json) =>
    CharacterEntry(
      id: json['id'] as String,
      appearance: AppearanceEntry.fromJson(
        json['appearance'] as Map<String, dynamic>,
      ),
      biography: BiographyEntry.fromJson(
        json['biography'] as Map<String, dynamic>,
      ),
      image: AttachmentEntry.fromJson(json['image'] as Map<String, dynamic>),
      name: json['name'] as String,
      powerstats: PowerStatsEntry.fromJson(
        json['powerstats'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$CharacterEntryToJson(CharacterEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'appearance': instance.appearance,
      'biography': instance.biography,
      'image': instance.image,
      'name': instance.name,
      'powerstats': instance.powerstats,
    };
