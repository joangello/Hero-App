part of 'favorite_characters_bloc.dart';

/// {@template characters_state}
/// Represents the state of the pets feature within the application.
///
/// The [FavoriteCharactersState] holds the current list of pets along with the
/// loading status, and is used by the [FavoriteCharactersState] to manage and
/// emit state changes in response to events.
/// {@endtemplate}
class FavoriteCharactersState extends Equatable {
  //#region Initializers

  /// {@macro characters_state}
  const FavoriteCharactersState({
    required this.characters,
    required this.status,
  });

  /// {@macro characters_state}
  factory FavoriteCharactersState.initial() {
    return const FavoriteCharactersState(
      characters: [],
      status: DataLoadStatus.initial,
    );
  }

  //#endregion

  //#region Properties

  /// A list of [Character] objects representing the heroes.
  final List<Character> characters;

  /// The current loading status.
  final DataLoadStatus status;

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [characters, status];

  //#endregion

  //#region Instance methods

  /// Creates a copy of this [CharactersState] with the given fields replaced
  /// by the new values.
  FavoriteCharactersState copyWith({
    List<Character>? characters,
    DataLoadStatus? status,
  }) {
    return FavoriteCharactersState(
      characters: characters ?? this.characters,
      status: status ?? this.status,
    );
  }

  //#endregion
}
