import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:character_api/character_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:utility/utility.dart';

import '../../../../domain/repository/favorites_repository.dart';

part 'characters_event.dart';
part 'characters_state.dart';

/// {@template characters_bloc}
/// A [Bloc] that manages the logic for retrieving the list of pets
/// associated with the authenticated user.
///
/// The [CharactersBloc] listens for [CharactersEvent]s and emits corresponding
/// [CharactersState]s based on the results of operations performed by the
/// [CharacterRepository]. It handles loading states, successful data retrieval,
/// and error reporting.
/// {@endtemplate}
class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  //#region Initializer

  /// {@macro characters_bloc}
  CharactersBloc({
    required this.characterRepository,
    required this.favoritesRepository,
  }) : super(CharactersState.initial()) {
    on<CharactersFavoriteToggledEvent>(
      _handleCharactersFavoriteToggledEvent,
    );
    on<CharactersRetrieveRequestedEvent>(
      _handleCharactersRetrieveRequestedEvent,
      transformer: throttleDroppable(throttleDuration),
    );
    on<CharactersSubscribeToFavoriteUpdatesEvent>(
      _handleCharactersSubscribeToFavoriteUpdatesEvent,
    );
  }

  //#endregion

  /// The current page that is being retrieved.
  @visibleForTesting
  int currentPage = 0;

  /// The number of total pages that can be retrieved.
  @visibleForTesting
  int totalPages = double.maxFinite.toInt();

  //#region Static properties

  /// Default throttle duration used for event transformers.
  static const throttleDuration = Duration(milliseconds: 100);

  //#endregion

  //#region Instance methods

  /// This transformer:
  /// - Throttles the incoming event stream, allowing at most one event to pass
  ///   through per [duration] window.
  /// - Applies the droppable concurrency strategy, meaning that if a new event
  ///   arrives while a previous one is still being processed, the new event is
  ///   discarded (not queued).
  ///
  /// This is especially useful for events that can be fired very frequently,
  /// such as scroll or typing events, where you only want to handle the latest
  /// intent and avoid spamming the BLoC with redundant requests.
  EventTransformer<E> throttleDroppable<E>(Duration duration) {
    return (events, mapper) {
      return droppable<E>().call(events.throttle(duration), mapper);
    };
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

  Future<void> _handleCharactersFavoriteToggledEvent(
    CharactersFavoriteToggledEvent event,
    Emitter<CharactersState> emit,
  ) async {
    await favoritesRepository.toggleFavorite(event.characterId);
  }

  Future<void> _handleCharactersRetrieveRequestedEvent(
    CharactersRetrieveRequestedEvent event,
    Emitter<CharactersState> emit,
  ) async {
    emit(state.copyWith(status: DataLoadStatus.loading));

    if (currentPage >= totalPages) return;

    try {
      final result = await characterRepository.retrieve(
        page: currentPage + 1,
        pageSize: 10,
      );

      currentPage = result.metadata.currentPage;
      totalPages = result.metadata.totalPages;

      final characters = result.content
          .map(
            (character) => character.copyWith(
              isFavorite: favoritesRepository.getFavoriteIds().contains(
                character.id,
              ),
            ),
          )
          .toList();

      emit(
        state.copyWith(
          characters: [...state.characters, ...characters],
          status: DataLoadStatus.success,
        ),
      );
    } catch (e) {
      addError(e);
      emit(state.copyWith(status: DataLoadStatus.failure));
    }
  }

  Future<void> _handleCharactersSubscribeToFavoriteUpdatesEvent(
    CharactersSubscribeToFavoriteUpdatesEvent event,
    Emitter<CharactersState> emit,
  ) async {
    await emit.forEach(
      favoritesRepository.favoriteIdsStream,
      onData: (favoriteIds) {
        final characters = state.characters
            .map(
              (character) => character.copyWith(
                isFavorite: favoriteIds.contains(character.id),
              ),
            )
            .toList();

        return state.copyWith(characters: characters);
      },
    );
  }

  //#endregion
}
