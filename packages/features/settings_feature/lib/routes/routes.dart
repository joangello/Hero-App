import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/screens.dart';

/// The settings screen path and name.
const String settingsScreen = '/settings';

/// {@template settings_experience}
/// A centralized route registry for all screens related to the pets
/// flow.
///
/// The [SettingsExperience] class contains a static list of [GoRoute]
/// definitions, each corresponding to a screen in the settings flow,
/// such as listing the pets, creating pets, etc.
///
/// ### Usage:
/// This can be imported and registered in your main GoRouter configuration:
///
/// ```dart
/// final router = GoRouter(
///   routes: [
///     ...SettingsExperience.routes,
///     ...OtherExperience.routes,
///   ],
/// );
/// ```
/// {@endtemplate}
class SettingsExperience {
  /// Creates all the routes supported by the settings flow.
  static List<GoRoute> routes = [
    GoRoute(
      path: '/settings',
      builder: (_, _) {
        return const SizedBox.shrink();
      },
    ),
  ];

  /// A [StatefulShellBranch] representing a distinct navigation stack within
  /// a [StatefulShellRoute].
  ///
  /// This branch includes the routes associated with the "Settings" section
  /// of the application. It allows the user to navigate through nested
  /// routes under this branch while preserving its state independently
  /// from other branches (e.g., Settings, Home).
  static StatefulShellBranch statefulShellBranch = StatefulShellBranch(
    routes: [
      GoRoute(
        name: settingsScreen,
        path: '/settings-index',
        builder: (_, _) => const SettingsScreen(),
      ),
    ],
  );
}
