// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'power_stats_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PowerStatsEntry _$PowerStatsEntryFromJson(Map<String, dynamic> json) =>
    PowerStatsEntry(
      combat: PowerStatsEntry._stringToInt(json['combat']),
      durability: PowerStatsEntry._stringToInt(json['durability']),
      intelligence: PowerStatsEntry._stringToInt(json['intelligence']),
      power: PowerStatsEntry._stringToInt(json['power']),
      speed: PowerStatsEntry._stringToInt(json['speed']),
      strength: PowerStatsEntry._stringToInt(json['strength']),
    );

Map<String, dynamic> _$PowerStatsEntryToJson(PowerStatsEntry instance) =>
    <String, dynamic>{
      'combat': instance.combat,
      'durability': instance.durability,
      'intelligence': instance.intelligence,
      'power': instance.power,
      'speed': instance.speed,
      'strength': instance.strength,
    };
