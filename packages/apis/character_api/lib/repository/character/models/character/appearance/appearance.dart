import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../../data_types/data_types.dart';
import '../../../../../resource/character/models/character/models.dart';

/// {@template appearance}
/// Represents the physical appearance of a hero (or villain).
/// {@endtemplate}
class Appearance extends Equatable {
  //#region Initializer

  /// {@macro appearance}
  const Appearance({
    required this.eyeColor,
    required this.gender,
    required this.hairColor,
    required this.height,
    required this.race,
    required this.weight,
  });

  /// {@macro appearance}
  factory Appearance.fromEntry(AppearanceEntry entry) {
    return Appearance(
      eyeColor: entry.eyeColor,
      gender: entry.gender,
      hairColor: entry.hairColor,
      height: entry.height,
      race: entry.race,
      weight: entry.weight,
    );
  }

  //#endregion

  /// Eye color (e.g. "Red", "Blue", "Green").
  final String eyeColor;

  /// The gender of the pet.
  @JsonKey(unknownEnumValue: CharacterGender.unknown)
  final CharacterGender gender;

  /// Hair color (e.g. "Blond", "Black", "-", etc.).
  final String hairColor;

  /// Height values, typically in imperial and metric units.
  final List<String> height;

  /// Race or species (e.g. "Human", "Android").
  final String race;

  /// Weight values, typically in imperial and metric units.
  final List<String> weight;

  //#region Equatable

  @override
  List<Object?> get props => [
    eyeColor,
    gender,
    hairColor,
    height,
    race,
    weight,
  ];

  //#endregion

  //#region Static Properties

  /// An empty value for this [AppearanceEntry].
  static const empty = Appearance(
    eyeColor: '',
    gender: CharacterGender.unknown,
    hairColor: '',
    height: [],
    race: '',
    weight: [],
  );

  //#endregion
}
