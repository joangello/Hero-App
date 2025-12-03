import 'package:equatable/equatable.dart';

import '../../../../resource/character/models/models.dart';
import 'models.dart';

/// {@template character}
/// Represents a superhero or villain with core attributes and nested details.
///
/// This class extends [Equatable] for easy comparison between instances.
/// {@endtemplate}
class Character extends Equatable {
  //#region Initializer

  /// {@macro character}
  const Character({
    required this.id,
    required this.appearance,
    required this.biography,
    required this.image,
    required this.isFavorite,
    required this.name,
    required this.powerstats,
  });

  /// {@macro character}
  factory Character.fromEntry(CharacterEntry entry) {
    return Character(
      id: entry.id,
      appearance: Appearance.fromEntry(entry.appearance),
      biography: Biography.fromEntry(entry.biography),
      image: Attachment.fromEntry(entry.image),
      isFavorite: false,
      name: entry.name,
      powerstats: PowerStats.fromEntry(entry.powerstats),
    );
  }

  //#endregion

  /// String identifier of the hero in the remote API (e.g. "20").
  final String id;

  /// Physical appearance including height, weight, gender, and more.
  final Appearance appearance;

  /// Biography details such as aliases, first appearance, and publisher.
  final Biography biography;

  /// The attachment for the image of the character.
  final Attachment image;

  /// The attachment for the image of the character.
  final bool isFavorite;

  /// Display name of the hero.
  final String name;

  /// Power statistics such as intelligence, strength, speed, etc.
  final PowerStats powerstats;

  //#region Getters

  /// Returns a normalized version of the character name suitable for use
  /// in asset paths or identifiers.
  String get characterName {
    return name.trim().toLowerCase().replaceAll(
      RegExp(r'\s+'),
      '-',
    );
  }

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [
    id,
    appearance,
    biography,
    image,
    isFavorite,
    name,
    powerstats,
  ];

  //#endregion

  //#region Static Properties

  /// An empty value for this [Character].
  static final empty = Character(
    id: '0',
    appearance: Appearance.empty,
    biography: Biography.empty,
    image: Attachment.empty,
    isFavorite: false,
    name: '',
    powerstats: PowerStats.empty,
  );

  //#endregion

  //#region Instance methods

  /// Returns a copy of this [Character] with the given fields updated.
  ///
  /// Any parameter that is omitted or `null` will keep the value from
  /// the current instance.
  Character copyWith({
    String? id,
    Appearance? appearance,
    Biography? biography,
    Attachment? image,
    bool? isFavorite,
    String? name,
    PowerStats? powerstats,
  }) {
    return Character(
      id: id ?? this.id,
      appearance: appearance ?? this.appearance,
      biography: biography ?? this.biography,
      image: image ?? this.image,
      isFavorite: isFavorite ?? this.isFavorite,
      name: name ?? this.name,
      powerstats: powerstats ?? this.powerstats,
    );
  }

  //#endregion
}
