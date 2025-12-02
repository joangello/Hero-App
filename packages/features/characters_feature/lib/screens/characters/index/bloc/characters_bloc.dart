import 'package:character_api/character_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utility/utility.dart';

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
  CharactersBloc({required this.characterRepository})
    : super(CharactersState.initial()) {
    on<CharactersRetrieveRequestedEvent>(
      _handleCharactersRetrieveRequestedEvent,
    );
  }

  /// The current page that is being retrieved.
  @visibleForTesting
  int currentPage = 0;

  /// The number of total pages that can be retrieved.
  @visibleForTesting
  int totalPages = double.maxFinite.toInt();

  //#endregion

  //#region Properties

  /// A repository responsible for handling pet-related data operations.
  final CharacterRepository characterRepository;

  //#endregion

  //#region Private methods

  Future<void> _handleCharactersRetrieveRequestedEvent(
    CharactersRetrieveRequestedEvent event,
    Emitter<CharactersState> emit,
  ) async {
    emit(state.copyWith(status: DataLoadStatus.loading));

    if (currentPage >= totalPages) return;

    try {
      final result = await characterRepository.retrieve(
        page: currentPage + 1,
        pageSize: 20,
      );

      currentPage = result.metadata.currentPage;
      totalPages = result.metadata.totalPages;

      emit(
        state.copyWith(
          characters: [...state.characters, ...result.content],
          status: DataLoadStatus.success,
        ),
      );
    } catch (e) {
      addError(e);
      emit(state.copyWith(status: DataLoadStatus.failure));
    }
  }

  //#endregion
}
