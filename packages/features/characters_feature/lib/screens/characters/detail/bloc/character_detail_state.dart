part of 'character_detail_bloc.dart';

/// {@template character_detail_state}
/// Represents the state of the pets feature within the application.
///
/// The [CharacterDetailState] holds the current list of pets along with the
/// loading status, and is used by the [CharacterDetailBloc] to manage and emit
/// state changes in response to events.
/// {@endtemplate}
class CharacterDetailState extends Equatable {
  //#region Initializers

  /// {@macro character_detail_state}
  const CharacterDetailState({required this.character, required this.status});

  /// {@macro character_detail_state}
  factory CharacterDetailState.initial() {
    return CharacterDetailState(
      character: Character.empty,
      status: DataLoadStatus.initial,
    );
  }

  //#endregion

  //#region Properties

  /// The current detailed data of the selected character.
  final Character character;

  /// The current loading status.
  final DataLoadStatus status;

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [character, status];

  //#endregion

  //#region Instance methods

  /// Creates a copy of this [CharacterDetailState] with the given fields
  /// replaced by the new values.
  CharacterDetailState copyWith({
    Character? character,
    DataLoadStatus? status,
  }) {
    return CharacterDetailState(
      character: character ?? this.character,
      status: status ?? this.status,
    );
  }

  //#endregion
}
