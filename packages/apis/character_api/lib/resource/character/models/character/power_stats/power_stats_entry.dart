import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'power_stats_entry.g.dart';

/// {@template power_stats_entry}
/// Represents numeric power statistics for a hero.
/// {@endtemplate}
@JsonSerializable()
class PowerStatsEntry extends Equatable {
  //#region Initializer

  /// {@macro power_stats_entry}
  const PowerStatsEntry({
    required this.combat,
    required this.durability,
    required this.intelligence,
    required this.power,
    required this.speed,
    required this.strength,
  });

  //#endregion

  /// Effectiveness in combat situations (0–100).
  @JsonKey(fromJson: _stringToInt)
  final int combat;

  /// Ability to withstand damage (0–100).
  @JsonKey(fromJson: _stringToInt)
  final int durability;

  /// How smart the character is (0–100).
  @JsonKey(fromJson: _stringToInt)
  final int intelligence;

  /// Overall power / energy level (0–100).
  @JsonKey(fromJson: _stringToInt)
  final int power;

  /// Movement speed of the character (0–100).
  @JsonKey(fromJson: _stringToInt)
  final int speed;

  /// Physical strength of the character (0–100).
  @JsonKey(fromJson: _stringToInt)
  final int strength;

  //#region Equatable

  @override
  List<Object?> get props => [
    combat,
    durability,
    intelligence,
    power,
    speed,
    strength,
  ];

  //#endregion

  //#region Static Properties

  /// An empty value for this [PowerStatsEntry].
  static const empty = PowerStatsEntry(
    combat: 0,
    durability: 0,
    intelligence: 0,
    power: 0,
    speed: 0,
    strength: 0,
  );

  static int _stringToInt(dynamic data) {
    return int.tryParse(data.toString()) ?? 0;
  }

  //#endregion

  //#region JsonSerializable

  /// {@macro power_stats_entry}
  static PowerStatsEntry fromJson(Map<String, dynamic> json) {
    return _$PowerStatsEntryFromJson(json);
  }

  /// {@macro power_stats_entry}
  Map<String, dynamic> toJson() => _$PowerStatsEntryToJson(this);

  //#endregion
}
