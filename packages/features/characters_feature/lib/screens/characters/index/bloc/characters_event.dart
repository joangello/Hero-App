part of 'characters_bloc.dart';

/// {@template characters_event}
/// Represents the base class for all events that can be dispatched to the
/// [CharactersBloc].
///
/// [CharactersEvent] is a sealed class that extends [Equatable] and serves as
/// the parent class for all specific event types related to pet-related
/// actions, such as loading the pet list, updating pet records, or handling
/// error events.
///
/// Extend this class to define more granular events as part of the pet
/// management flow within the application.
/// {@endtemplate}
sealed class CharactersEvent extends Equatable {
  //#region Initializer

  /// {@macro characters_event}
  const CharactersEvent();

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [];

  //#endregion
}

/// {@template characters_favorite_toggled_event}
/// Fired when the user toggles the favorite status of a character.
///
/// The [characterId] identifies which character should be added or removed
/// from the favorites set.
/// {@endtemplate}
class CharactersFavoriteToggledEvent extends CharactersEvent {
  //#region Initializer

  /// {@macro characters_favorite_toggled_event}
  const CharactersFavoriteToggledEvent(this.characterId);

  //#endregion

  /// The ID of the character whose favorite state should be toggled.
  final String characterId;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [characterId];
}

/// {@template characters_retrieve_requested_event}
/// An event that triggers the retrieval of the pet list.
///
/// This event is dispatched to the [CharactersBloc] when the application needs
/// to load the list of pets associated with the current authenticated user.
/// {@endtemplate}
class CharactersRetrieveRequestedEvent extends CharactersEvent {
  //#region Initializer

  /// {@macro characters_retrieve_requested_event}
  const CharactersRetrieveRequestedEvent();

  //#endregion
}

/// {@template characters_subscribe_to_favorite_updates_event}
/// Event triggered to subscribe to favorite updates.
/// {@endtemplate}
class CharactersSubscribeToFavoriteUpdatesEvent extends CharactersEvent {
  //#region Initializer

  /// {@macro characters_subscribe_to_favorite_updates_event}
  const CharactersSubscribeToFavoriteUpdatesEvent();

  //#endregion
}
