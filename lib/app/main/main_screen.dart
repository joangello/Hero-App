import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// {@template navigation_destination}
/// Defines the available destinations in the app's main navigation structure.
///
/// This enum is typically used to represent the user's current
/// location within the application, and is useful for routing.
/// {@endtemplate}
enum AppNavigationDestination {
  /// Represents the home or default landing section of the application.
  home,

  /// Represents the pets module, which may include the information of the
  /// pets.
  search,

  ///.
  favorite,

  /// Represents the settings or configuration section of the application,
  /// typically containing user preferences or global controls.
  settings;

  ///#region Instance methods

  /// Returns The icon for the tabs.
  Widget icon(BuildContext context, {required bool isSelected}) {
    final color = isSelected
        ? context.theme.colorScheme.scrim
        : context.theme.dsColorScheme.neutral.shade30;

    final icon = switch (this) {
      AppNavigationDestination.home => DSIcons.home,
      AppNavigationDestination.search => DSIcons.search,
      AppNavigationDestination.favorite => DSIcons.check,
      AppNavigationDestination.settings => DSIcons.gear,
    };

    return DSSvgIcon(icon, color: color, size: context.theme.sizeTheme.xlg);
  }

  /// Returns The localized label for the tab.
  String localized(BuildContext context) {
    return switch (this) {
      AppNavigationDestination.home => 'Inicio',
      AppNavigationDestination.search => 'Busqueda',
      AppNavigationDestination.favorite => 'Favoritos',
      AppNavigationDestination.settings => 'Ajustes',
    };
  }

  //#endregion
}

/// {@template main_screen}
/// The main layout widget that demonstrates nested navigation using
/// a `BottomNavigationBar` or similar UI.
///
/// Each navigation item maintains its own navigation stack via a
/// persistent navigator, preserving state across tabs.
///
/// This pattern allows for:
///
/// - Independent navigation stacks per tab
/// - Seamless deep linking into nested routes
/// - Back navigation scoped to the active branch
/// - A scalable foundation for apps with multiple navigation sections
///
/// This screen typically wraps a `NavigationShell` from GoRouter's
/// [StatefulShellRoute].
/// {@endtemplate}
class MainScreen extends StatelessWidget {
  //#region Initializer

  /// {@macro main_in_screen}
  const MainScreen({
    required this.navigationShell,
    super.key,
  });

  //#endregion

  //#region Properties

  /// A widget for managing the state of a [StatefulShellRoute].
  final StatefulNavigationShell navigationShell;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        destinations: AppNavigationDestination.values.map((destination) {
          return NavigationDestination(
            label: destination.localized(context),
            icon: destination.icon(
              context,
              isSelected: destination.index == navigationShell.currentIndex,
            ),
          );
        }).toList(),
        onDestinationSelected: _goBranch,
      ),
    );
  }

  //#endregion

  //#region Private methods

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      // A common pattern when using bottom navigation bars is to support
      // navigating to the initial location when tapping the item that is
      // already active. This example demonstrates how to support this behavior,
      // using the initialLocation parameter of goBranch.
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  //#endregion
}
