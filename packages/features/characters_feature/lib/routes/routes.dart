import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/characters/detail/character_detail_screen.dart';
import '../screens/screens.dart';

/// The character detail screen name.
const String characterDetailScreen = '/character-detail';

/// The characters screen path and name.
const String charactersScreen = '/characters';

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
          path: ':id',
          builder: (_, state) {
            return CharacterDetailScreen(id: state.pathParameters['id']!);
          },
        ),
      ],
      builder: (_, _) {
        return const SizedBox.shrink();
      },
    ),
  ];

  /// A [StatefulShellBranch] representing a distinct navigation stack within
  /// a [StatefulShellRoute].
  ///
  /// This branch includes the routes associated with the "Pets" section
  /// of the application. It allows the user to navigate through nested
  /// routes under this branch while preserving its state independently
  /// from other branches (e.g., Settings, Home).
  static StatefulShellBranch statefulShellBranch = StatefulShellBranch(
    routes: [
      GoRoute(
        name: charactersScreen,
        path: '/characters-index',
        builder: (_, _) => const CharactersScreen(),
      ),
    ],
  );
}
