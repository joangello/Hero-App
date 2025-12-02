import 'package:equatable/equatable.dart';

import '../../../../../resource/character/models/models.dart';

/// {@template power_stats}
/// Represents numeric power statistics for a hero.
/// {@endtemplate}
class PowerStats extends Equatable {
  //#region Initializer

  /// {@macro power_stats}
  const PowerStats({
    required this.combat,
    required this.durability,
    required this.intelligence,
    required this.power,
    required this.speed,
    required this.strength,
  });

  /// {@macro power_stats}
  factory PowerStats.fromEntry(PowerStatsEntry entry) {
    return PowerStats(
      combat: entry.combat,
      durability: entry.durability,
      intelligence: entry.intelligence,
      power: entry.power,
      speed: entry.speed,
      strength: entry.strength,
    );
  }

  //#endregion

  /// Effectiveness in combat situations (0–100).
  final int combat;

  /// Ability to withstand damage (0–100).
  final int durability;

  /// How smart the character is (0–100).
  final int intelligence;

  /// Overall power / energy level (0–100).
  final int power;

  /// Movement speed of the character (0–100).
  final int speed;

  /// Physical strength of the character (0–100).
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

  /// An empty value for this [PowerStats].
  static const empty = PowerStats(
    combat: 0,
    durability: 0,
    intelligence: 0,
    power: 0,
    speed: 0,
    strength: 0,
  );

  //#endregion
}
