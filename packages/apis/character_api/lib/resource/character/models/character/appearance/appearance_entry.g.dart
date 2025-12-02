// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appearance_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppearanceEntry _$AppearanceEntryFromJson(
  Map<String, dynamic> json,
) => AppearanceEntry(
  eyeColor: json['eye-color'] as String,
  gender: $enumDecode(
    _$CharacterGenderEnumMap,
    json['gender'],
    unknownValue: CharacterGender.unknown,
  ),
  hairColor: json['hair-color'] as String,
  height: (json['height'] as List<dynamic>).map((e) => e as String).toList(),
  race: json['race'] as String,
  weight: (json['weight'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$AppearanceEntryToJson(AppearanceEntry instance) =>
    <String, dynamic>{
      'eye-color': instance.eyeColor,
      'gender': _$CharacterGenderEnumMap[instance.gender]!,
      'hair-color': instance.hairColor,
      'height': instance.height,
      'race': instance.race,
      'weight': instance.weight,
    };

const _$CharacterGenderEnumMap = {
  CharacterGender.female: 'Female',
  CharacterGender.male: 'Male',
  CharacterGender.unknown: 'unknown',
};
