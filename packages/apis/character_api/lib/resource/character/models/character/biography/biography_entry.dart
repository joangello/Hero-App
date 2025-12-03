import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../../data_types/alignment/character_alignment.dart';

part 'biography_entry.g.dart';

/// {@template biography_entry}
/// Represents the biography and background information of a hero.
/// {@endtemplate}
@JsonSerializable()
class BiographyEntry extends Equatable {
  //#region Initializer

  /// {@macro biography_entry}
  const BiographyEntry({
    required this.aliases,
    required this.alignment,
    required this.alterEgos,
    required this.fullName,
    required this.publisher,
  });

  //#endregion

  /// List of known aliases or alternative names.
  final List<String> aliases;

  /// Moral alignment (e.g. "good", "bad", "neutral").
  @JsonKey(unknownEnumValue: CharacterAlignment.unknown)
  final CharacterAlignment alignment;

  /// Summary of alter egos, if any (e.g. "No alter egos found.").
  @JsonKey(name: 'alter-egos')
  final String alterEgos;

  /// The character's full legal name (may be empty).
  @JsonKey(name: 'full-name')
  final String fullName;

  /// Publisher or universe (e.g. "DC Comics", "Marvel Comics").
  final String publisher;

  //#region Equatable

  @override
  List<Object?> get props => [
    aliases,
    alignment,
    alterEgos,
    fullName,
    publisher,
  ];

  //#endregion

  //#region Static Properties

  /// An empty value for this [BiographyEntry].
  static const empty = BiographyEntry(
    aliases: [],
    alignment: CharacterAlignment.unknown,
    alterEgos: '',
    fullName: '',
    publisher: '',
  );

  //#endregion

  //#region JsonSerializable

  /// {@macro biography_entry}
  static BiographyEntry fromJson(Map<String, dynamic> json) {
    return _$BiographyEntryFromJson(json);
  }

  /// {@macro biography_entry}
  Map<String, dynamic> toJson() => _$BiographyEntryToJson(this);

  //#endregion
}
