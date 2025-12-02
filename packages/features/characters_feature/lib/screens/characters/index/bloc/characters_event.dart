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
