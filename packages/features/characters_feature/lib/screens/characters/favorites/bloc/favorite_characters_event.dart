part of 'favorite_characters_bloc.dart';

/// {@template favorite_characters_event}
/// Base class for all events related to favorite characters.
///
/// This sealed class groups together all possible events that can be
/// dispatched to the [FavoriteCharactersBloc]. Concrete event types
/// extend this class to represent specific user actions or triggers,
/// such as:
///
/// - starting the subscription to favorite updates,
/// - toggling the favorite state of a character,
/// - refreshing the favorites list, etc.
/// {@endtemplate}
sealed class FavoriteCharactersEvent extends Equatable {
  const FavoriteCharactersEvent();

  @override
  List<Object?> get props => [];
}

/// {@template favorite_subscribe_to_favorite_characters_updates_event}
/// Fired when the favorites screen wants to start
/// listening for favorite updates.
/// {@endtemplate}
class FavoriteSubscribeToFavoriteCharactersUpdatedsEvent
    extends FavoriteCharactersEvent {
  //#region Initializer

  /// {@macro favorite_subscribe_to_favorite_characters_updates_event}
  const FavoriteSubscribeToFavoriteCharactersUpdatedsEvent();

  //#endregion
}

/// {@template favorite_toggled_event}
/// Fired when the user toggles the favorite status of a character.
///
/// The [characterId] identifies which character should be added or removed
/// from the favorites set.
/// {@endtemplate}
class FavoriteToggledEvent extends FavoriteCharactersEvent {
  //#region Initializer

  /// {@macro favorite_toggled_event}
  const FavoriteToggledEvent(this.characterId);

  //#endregion

  /// The ID of the character whose favorite state should be toggled.
  final String characterId;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [characterId];
}
