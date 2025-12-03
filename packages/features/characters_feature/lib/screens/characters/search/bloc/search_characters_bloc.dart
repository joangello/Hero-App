import 'package:bloc/bloc.dart';
import 'package:character_api/character_api.dart';
import 'package:equatable/equatable.dart';
import 'package:stream_transform/stream_transform.dart';

part 'search_characters_event.dart';
part 'search_characters_state.dart';

/// {@template search_characters_bloc}
///
/// Handles the communication between Search address view
/// and its state and events.
///
/// {@endtemplate}
class SearchCharactersBloc
    extends Bloc<SearchCharactersEvent, SearchCharactersState> {
  //#region Initializer

  /// {@macro search_characters_bloc}
  SearchCharactersBloc({required CharacterRepository characterRepository})
    : _characterRepository = characterRepository,
      super(SearchCharactersState.initial()) {
    on<SearchCharacterChangedEvent>(
      _handleSearchChanged,
      transformer: (e, m) =>
          e.debounce(const Duration(milliseconds: 500)).switchMap(m),
    );
    on<SearchCharacterDeleteSearchEvent>(_handleDeleteSearch);
  }

  //#endregion

  final CharacterRepository _characterRepository;

  //#region Private methods

  Future<void> _handleDeleteSearch(
    SearchCharacterDeleteSearchEvent event,
    Emitter<SearchCharactersState> emit,
  ) async {
    emit(state.copyWith(searches: []));
  }

  Future<void> _handleSearchChanged(
    SearchCharacterChangedEvent event,
    Emitter<SearchCharactersState> emit,
  ) async {
    try {
      if (event.name.isEmpty) {
        emit(state.copyWith(searches: []));
        return;
      }

      final results = await _characterRepository.search(event.name);

      emit(state.copyWith(searches: results));
    } catch (e, s) {
      addError(e, s);
    }
  }

  //#endregion
}
