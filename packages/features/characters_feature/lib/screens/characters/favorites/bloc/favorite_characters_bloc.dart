import 'package:bloc/bloc.dart';
import 'package:character_api/character_api.dart';
import 'package:equatable/equatable.dart';
import 'package:utility/data_types/data_load_status.dart';
import 'package:utility/utility.dart';

import '../../../../domain/repository/favorites_repository.dart';

part 'favorite_characters_event.dart';
part 'favorite_characters_state.dart';

/// {@template favorite_characters_bloc}
/// A [Bloc] that manages the logic for retrieving the list of pets
/// associated with the authenticated user.
/// {@endtemplate}
class FavoriteCharactersBloc
    extends Bloc<FavoriteCharactersEvent, FavoriteCharactersState> {
  //#region Initializer

  /// {@macro favorite_characters_bloc}
  FavoriteCharactersBloc({
    required this.characterRepository,
    required this.favoritesRepository,
  }) : super(FavoriteCharactersState.initial()) {
    on<FavoriteSubscribeToFavoriteCharactersUpdatedsEvent>(
      _handleFavoriteSubscribeToFavoriteCharactersUpdatedsEvent,
    );
    on<FavoriteToggledEvent>(
      _handleFavoriteToggledEvent,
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

  Future<void> _handleFavoriteToggledEvent(
    FavoriteToggledEvent event,
    Emitter<FavoriteCharactersState> emit,
  ) async {
    await favoritesRepository.toggleFavorite(event.characterId);
  }

  Future<void> _handleFavoriteSubscribeToFavoriteCharactersUpdatedsEvent(
    FavoriteSubscribeToFavoriteCharactersUpdatedsEvent event,
    Emitter<FavoriteCharactersState> emit,
  ) async {
    await emit.onEach(
      favoritesRepository.favoriteIdsStream,
      onData: (favoriteIds) async {
        final favorites = await Future.wait(
          favoriteIds.map((favoriteId) async {
            final id = int.parse(favoriteId);
            final character = await characterRepository.show(id);

            return character.copyWith(
              isFavorite: favoriteIds.contains(character.id),
            );
          }),
        );

        return emit(state.copyWith(characters: favorites));
      },
    );
  }

  //#endregion
}
