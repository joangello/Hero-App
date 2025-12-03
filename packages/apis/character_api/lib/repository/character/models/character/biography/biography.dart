import 'package:equatable/equatable.dart';

import '../../../../../data_types/alignment/character_alignment.dart';
import '../../../../../resource/character/models/character/biography/biography_entry.dart'
    show BiographyEntry;

/// {@template biography}
/// Represents the biography and background information of a hero.
/// {@endtemplate}
class Biography extends Equatable {
  //#region Initializer

  /// {@macro biography}
  const Biography({
    required this.aliases,
    required this.alignment,
    required this.alterEgos,
    required this.fullName,
    required this.publisher,
  });

  /// {@macro biography}
  factory Biography.fromEntry(BiographyEntry entry) {
    return Biography(
      aliases: entry.aliases,
      alignment: entry.alignment,
      alterEgos: entry.alterEgos,
      fullName: entry.fullName,
      publisher: entry.publisher,
    );
  }

  //#endregion

  /// List of known aliases or alternative names.
  final List<String> aliases;

  /// Moral alignment (e.g. "good", "bad", "neutral").
  final CharacterAlignment alignment;

  /// Summary of alter egos, if any (e.g. "No alter egos found.").
  final String alterEgos;

  /// The character's full legal name (may be empty).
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

  /// An empty value for this [Biography].
  static const empty = Biography(
    aliases: [],
    alignment: CharacterAlignment.unknown,
    alterEgos: '',
    fullName: '',
    publisher: '',
  );

  //#endregion
}
