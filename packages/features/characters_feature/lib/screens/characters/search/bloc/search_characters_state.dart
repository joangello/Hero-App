part of 'search_characters_bloc.dart';

/// {@template search_characters_state}
///
/// Represents the state of [SearchCharactersBloc].
///
/// {@endtemplate}
class SearchCharactersState extends Equatable {
  //#region Initializers

  /// {@macro search_characters_state}
  const SearchCharactersState({
    required this.searches,
  });

  /// {@macro search_characters_state}
  factory SearchCharactersState.initial() {
    return const SearchCharactersState(
      searches: [],
    );
  }

  /// Contains the list of searched movies.
  final List<Character> searches;

  @override
  List<Object> get props => [
    searches,
  ];

  //#endregion

  //#region Instances methods

  /// Creates a copy of this [SearchCharactersState] with the given fields
  /// replaced by the new values.
  SearchCharactersState copyWith({
    List<Character>? searches,
  }) {
    return SearchCharactersState(
      searches: searches ?? this.searches,
    );
  }

  //#endregion
}
