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

  /// Display name of the hero.
  final String name;

  /// Power statistics such as intelligence, strength, speed, etc.
  final PowerStats powerstats;

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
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

  /// An empty value for this [Character].
  static final empty = Character(
    id: '0',
    appearance: Appearance.empty,
    biography: Biography.empty,
    image: Attachment.empty,
    name: '',
    powerstats: PowerStats.empty,
  );

  //#endregion
}
