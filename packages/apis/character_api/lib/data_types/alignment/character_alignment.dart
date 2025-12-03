import 'package:json_annotation/json_annotation.dart';

/// {@template character_alignment}
/// Represents the moral alignment of a character (hero, villain or neutral).
///
/// This maps the `alignment` field from the SuperHero-style APIs,
/// where values are typically `"good"`, `"bad"` or `"unknown"`.
/// {@endtemplate}
@JsonEnum()
enum CharacterAlignment {
  /// Represents a character that is generally considered a villain.
  @JsonValue('bad')
  bad,

  /// Represents a character that is generally considered a hero.
  @JsonValue('good')
  good,

  /// Represents a character whose alignment is unknown, neutral,
  /// or not specified by the API.
  @JsonValue('unknown')
  unknown;

  /// True if the character can be treated as a hero.
  bool get isHero => this == CharacterAlignment.good;

  /// True if the character can be treated as a villain.
  bool get isVillain => this == CharacterAlignment.bad;

  /// Label you can use directly in the UI.
  String localized() {
    return switch (this) {
      CharacterAlignment.good => 'Hero',
      CharacterAlignment.bad => 'Villain',
      CharacterAlignment.unknown => 'Unknown',
    };
  }
}
