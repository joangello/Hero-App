import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/characters/detail/character_detail_screen.dart';

/// The character detail screen name.
const String characterDetailScreen = '/character-detail';

/// The characters screen path and name.
const String charactersScreen = '/characters';

/// The favorite characters screen path and name.
const String favoriteCharactersScreen = '/favorite-characters';

/// The search characters screen path and name.
const String searchCharactersScreen = '/characters-search';

/// {@template pets_experience}
/// A centralized route registry for all screens related to the characters
/// flow.
///
/// The [CharactersExperience] class contains a static list of [GoRoute]
/// definitions, each corresponding to a screen in the pets flow,
/// such as listing the pets, creating pets, etc.
///
/// ### Usage:
/// This can be imported and registered in your main GoRouter configuration:
///
/// ```dart
/// final router = GoRouter(
///   routes: [
///     ...CharactersExperience.routes,
///     ...OtherExperience.routes,
///   ],
/// );
/// ```
/// {@endtemplate}
class CharactersExperience {
  /// Creates all the routes supported by the characters flow.
  static List<GoRoute> routes = [
    GoRoute(
      path: '/characters',
      routes: [
        GoRoute(
          name: characterDetailScreen,
          path: ':id/:name',
          builder: (_, state) {
            return CharacterDetailScreen(
              id: int.parse(state.pathParameters['id']!),
              name: state.pathParameters['name']!,
            );
          },
        ),
      ],
      builder: (_, _) {
        return const SizedBox.shrink();
      },
    ),
  ];
}
