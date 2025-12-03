part of 'search_characters_bloc.dart';

/// {@template search_characters_event}
///
/// Represents the base event of [SearchCharactersBloc]
///
/// {@endtemplate}
sealed class SearchCharactersEvent extends Equatable {
  //#region Initializers

  /// {@macro search_characters_event}
  const SearchCharactersEvent();

  //#endregion

  @override
  List<Object> get props => [];
}

/// {@template search_character_delete_search_event}
/// This event is executed when the user delete the search.
///
/// {@endtemplate}
class SearchCharacterDeleteSearchEvent extends SearchCharactersEvent {
  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [];
}

/// {@template search_character_changed_event}
/// This event is executed when the user selects
/// an element from the search.
///
/// {@endtemplate}
class SearchCharacterChangedEvent extends SearchCharactersEvent {
  //#region Initializers

  /// {@macro search_character_changed_event}
  const SearchCharacterChangedEvent(this.name);

  /// The search text entered by the user.
  final String name;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [name];
}
