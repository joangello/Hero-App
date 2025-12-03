import 'package:character_api/repository/character/models/character/character.dart';
import 'package:character_api/repository/character/repository/character_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utility/utility.dart';

import '../../../../domain/repository/favorites_repository.dart';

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
  CharacterDetailBloc({
    required this.characterRepository,
    required this.favoritesRepository,
  }) : super(CharacterDetailState.initial()) {
    on<CharacterDetailFavoriteToggledEvent>(
      _handleCharacterDetailFavoriteToggledEvent,
    );
    on<CharacterDetailRetrieveRequestedEvent>(
      _handleCharacterDetailRetrieveRequestedEvent,
    );
    on<CharacterDetailSubscribeToFavoriteUpdatesEvent>(
      _handleCharacterDetailSubscribeToFavoriteUpdatesEvent,
    );
  }

  //#endregion

  //#region Properties

  /// A repository responsible for handling pet-related data operations.
  final CharacterRepository characterRepository;

  /// A repository responsible for handling favorites-related data
  /// operations.
  final FavoritesRepository favoritesRepository;

  //#endregion

  //#region Private methods

  Future<void> _handleCharacterDetailFavoriteToggledEvent(
    CharacterDetailFavoriteToggledEvent event,
    Emitter<CharacterDetailState> emit,
  ) async {
    await favoritesRepository.toggleFavorite(event.characterId);
  }

  Future<void> _handleCharacterDetailRetrieveRequestedEvent(
    CharacterDetailRetrieveRequestedEvent event,
    Emitter<CharacterDetailState> emit,
  ) async {
    emit(state.copyWith(status: DataLoadStatus.loading));

    try {
      var character = await characterRepository.show(event.id);

      character = character.copyWith(
        isFavorite: favoritesRepository.getFavoriteIds().contains(
          character.id,
        ),
      );

      emit(
        state.copyWith(character: character, status: DataLoadStatus.success),
      );
    } catch (e) {
      addError(e);
      emit(state.copyWith(status: DataLoadStatus.failure));
    }
  }

  Future<void> _handleCharacterDetailSubscribeToFavoriteUpdatesEvent(
    CharacterDetailSubscribeToFavoriteUpdatesEvent event,
    Emitter<CharacterDetailState> emit,
  ) async {
    await emit.forEach(
      favoritesRepository.favoriteIdsStream,
      onData: (favoriteIds) {
        var character = state.character;

        character = character.copyWith(
          isFavorite: favoriteIds.contains(
            state.character.id,
          ),
        );

        return state.copyWith(character: character);
      },
    );
  }

  //#endregion
}
