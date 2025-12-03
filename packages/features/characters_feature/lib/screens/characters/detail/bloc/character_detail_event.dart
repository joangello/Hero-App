part of 'character_detail_bloc.dart';

/// {@template character_detail_event}
/// Base class for all events related to the pet detail feature.
///
/// [ CharacterDetailEvent] serves as the sealed superclass for events that
/// trigger actions or data loading for a pet's detailed view. Subclasses
/// represent specific events such as retrieving pet details from the backend.
///
/// Extend this class to define new types of events for the pet detail logic.
/// {@endtemplate}
sealed class CharacterDetailEvent extends Equatable {
  //#region Initializer

  /// {@macro character_detail_event}
  const CharacterDetailEvent();

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [];

  //#endregion
}

/// {@template character_detail_retrieve_requested_event}
/// Event dispatched to retrieve the detailed information of a specific pet.
///
/// This event typically triggers a data fetch from a backend service to load
/// full information about the pet, such as breed, medical history, and other
/// profile attributes.
///
/// Handlers of this event are expected to perform side-effects like making an
/// API call and then emit a new state with the fetched pet data.
/// {@endtemplate}
class CharacterDetailRetrieveRequestedEvent extends CharacterDetailEvent {
  //#region Initializer

  /// {@macro character_detail_retrieve_requested_event}
  const CharacterDetailRetrieveRequestedEvent(this.id);

  //#endregion

  //#region Properties

  /// The unique identifier of the pet whose details should be fetched.
  final int id;

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [id];

  //#endregion
}

/// {@template character_detail_favorite_toggled_event}
/// Fired when the user toggles the favorite status of a character.
///
/// The [characterId] identifies which character should be added or removed
/// from the favorites set.
/// {@endtemplate}
class CharacterDetailFavoriteToggledEvent extends CharacterDetailEvent {
  //#region Initializer

  /// {@macro character_detail_favorite_toggled_event}
  const CharacterDetailFavoriteToggledEvent(this.characterId);

  //#endregion

  /// The ID of the character whose favorite state should be toggled.
  final String characterId;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [characterId];
}

/// {@template character_detail_subscribe_to_favorite_updates_event}
/// Event triggered to subscribe to favorite updates.
/// {@endtemplate}
class CharacterDetailSubscribeToFavoriteUpdatesEvent
    extends CharacterDetailEvent {
  //#region Initializer

  /// {@macro character_detail_subscribe_to_favorite_updates_event}
  const CharacterDetailSubscribeToFavoriteUpdatesEvent();

  //#endregion
}
