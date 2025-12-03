import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../../data_types/data_types.dart';

part 'appearance_entry.g.dart';

/// {@template appearance_entry}
/// Represents the physical appearance of a hero (or villain).
/// {@endtemplate}
@JsonSerializable()
class AppearanceEntry extends Equatable {
  //#region Initializer

  /// {@macro appearance_entry}
  const AppearanceEntry({
    required this.eyeColor,
    required this.gender,
    required this.hairColor,
    required this.height,
    required this.race,
    required this.weight,
  });

  //#endregion

  /// Eye color (e.g. "Red", "Blue", "Green").
  @JsonKey(name: 'eye-color')
  final String eyeColor;

  /// The gender of the pet.
  @JsonKey(unknownEnumValue: CharacterGender.unknown)
  final CharacterGender gender;

  /// Hair color (e.g. "Blond", "Black", "-", etc.).
  @JsonKey(name: 'hair-color')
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
  static const empty = AppearanceEntry(
    eyeColor: '',
    gender: CharacterGender.unknown,
    hairColor: '',
    height: [],
    race: '',
    weight: [],
  );

  //#endregion

  //#region JsonSerializable

  /// {@macro appearance_entry}
  static AppearanceEntry fromJson(Map<String, dynamic> json) {
    return _$AppearanceEntryFromJson(json);
  }

  /// {@macro appearance_entry}
  Map<String, dynamic> toJson() => _$AppearanceEntryToJson(this);

  //#endregion
}
