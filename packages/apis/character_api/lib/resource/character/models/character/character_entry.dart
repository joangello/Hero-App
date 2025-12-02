import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import 'models.dart';

part 'character_entry.g.dart';

/// {@template character_entry}
/// Represents a superhero or villain with core attributes and nested details.
/// {@endtemplate}
@JsonSerializable()
class CharacterEntry extends Equatable {
  //#region Initializer

  /// {@macro character_entry}
  const CharacterEntry({
    required this.id,
    required this.appearance,
    required this.biography,
    required this.image,
    required this.name,
    required this.powerstats,
  });

  //#endregion

  /// String identifier of the hero in the remote API (e.g. "20").
  final String id;

  /// Physical appearance including height, weight, gender, and more.
  final AppearanceEntry appearance;

  /// Biography details such as aliases, first appearance, and publisher.
  final BiographyEntry biography;

  /// The attachment for the image of the character.
  final AttachmentEntry image;

  /// Display name of the hero.
  final String name;

  /// Power statistics such as intelligence, strength, speed, etc.
  final PowerStatsEntry powerstats;

  //#region Equatable

  @override
  List<Object?> get props => [
    id,
    appearance,
    biography,
    image,
    name,
    powerstats,
  ];

  //#endregion

  //#region Static Properties

  /// An empty value for this [CharacterEntry].
  static final empty = CharacterEntry(
    id: '0',
    appearance: AppearanceEntry.empty,
    biography: BiographyEntry.empty,
    image: AttachmentEntry.empty,
    name: '',
    powerstats: PowerStatsEntry.empty,
  );

  //#endregion

  //#region JsonSerializable

  /// {@macro character_entry}
  static CharacterEntry fromJson(Map<String, dynamic> json) {
    return _$CharacterEntryFromJson(json);
  }

  /// {@macro character_entry}
  Map<String, dynamic> toJson() => _$CharacterEntryToJson(this);

  //#endregion
}
