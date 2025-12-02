part of 'characters_bloc.dart';

/// {@template characters_state}
/// Represents the state of the pets feature within the application.
///
/// The [CharactersState] holds the current list of pets along with the
/// loading status, and is used by the [CharactersBloc] to manage and emit
/// state changes in response to events.
/// {@endtemplate}
class CharactersState extends Equatable {
  //#region Initializers

  /// {@macro characters_state}
  const CharactersState({required this.characters, required this.status});

  /// {@macro characters_state}
  factory CharactersState.initial() {
    return const CharactersState(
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
  CharactersState copyWith({
    List<Character>? characters,
    DataLoadStatus? status,
  }) {
    return CharactersState(
      characters: characters ?? this.characters,
      status: status ?? this.status,
    );
  }

  //#endregion
}
