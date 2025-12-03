import 'package:json_annotation/json_annotation.dart';

/// {@template character_gender}
/// Represents the biological sex of a character.
/// {@endtemplate}
@JsonEnum()
enum CharacterGender {
  /// Represents a female biological sex.
  @JsonValue('Female')
  female,

  /// Represents a male biological sex.
  @JsonValue('Male')
  male,

  /// Represents an unknown or unspecified biological sex.
  @JsonValue('unknown')
  unknown,
}
