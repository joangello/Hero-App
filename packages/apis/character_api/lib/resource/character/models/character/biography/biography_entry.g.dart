// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biography_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BiographyEntry _$BiographyEntryFromJson(Map<String, dynamic> json) =>
    BiographyEntry(
      aliases: (json['aliases'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      alignment: $enumDecode(
        _$CharacterAlignmentEnumMap,
        json['alignment'],
        unknownValue: CharacterAlignment.unknown,
      ),
      alterEgos: json['alter-egos'] as String,
      fullName: json['full-name'] as String,
      publisher: json['publisher'] as String,
    );

Map<String, dynamic> _$BiographyEntryToJson(BiographyEntry instance) =>
    <String, dynamic>{
      'aliases': instance.aliases,
      'alignment': _$CharacterAlignmentEnumMap[instance.alignment]!,
      'alter-egos': instance.alterEgos,
      'full-name': instance.fullName,
      'publisher': instance.publisher,
    };

const _$CharacterAlignmentEnumMap = {
  CharacterAlignment.bad: 'bad',
  CharacterAlignment.good: 'good',
  CharacterAlignment.unknown: 'unknown',
};
