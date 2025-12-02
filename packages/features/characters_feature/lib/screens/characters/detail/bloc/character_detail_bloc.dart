import 'package:character_api/repository/character/models/character/character.dart';
import 'package:character_api/repository/character/repository/character_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utility/utility.dart';

part 'character_detail_event.dart';
part 'character_detail_state.dart';

/// {@template character_detail_bloc}
/// A [Bloc] responsible for managing the state of a single pet’s detailed
/// information.
///
/// The [CharacterDetailBloc] reacts to events such as
/// [CharacterDetailRetrieveRequestedEvent] to load and manage the full profile
/// of a pet, including attributes like name, breed, weight, and other
/// associated metadata.
///
/// This BLoC communicates with the [CharacterRepository] to fetch pet details
/// from the backend and updates the [CharacterDetailState] accordingly.
/// {@endtemplate}
class CharacterDetailBloc
    extends Bloc<CharacterDetailEvent, CharacterDetailState> {
  //#region Initializer

  /// {@macro character_detail_bloc}
  CharacterDetailBloc({required this.characterRepository})
    : super(CharacterDetailState.initial()) {
    on<CharacterDetailRetrieveRequestedEvent>(
      _handleCharacterDetailRetrieveRequestedEvent,
    );
  }

  //#endregion

  //#region Properties

  /// A repository responsible for handling pet-related data operations.
  final CharacterRepository characterRepository;

  //#endregion

  //#region Private methods

  Future<void> _handleCharacterDetailRetrieveRequestedEvent(
    CharacterDetailRetrieveRequestedEvent event,
    Emitter<CharacterDetailState> emit,
  ) async {
    emit(state.copyWith(status: DataLoadStatus.loading));

    try {
      final character = await characterRepository.show(event.id);

      emit(
        state.copyWith(character: character, status: DataLoadStatus.success),
      );
    } catch (e) {
      addError(e);
      emit(state.copyWith(status: DataLoadStatus.failure));
    }
  }

  //#endregion
}
