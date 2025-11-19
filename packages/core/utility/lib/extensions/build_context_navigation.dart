// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A set of extensions for the [BuildContext] class that provides a more fluent
/// way to navigate between screens.
extension BuildContextNavigation on BuildContext {
  /// The state from the closest instance of this class that encloses the given
  /// context.
  NavigatorState get navigator => Navigator.of(this);

  /// Finds the current GoRouter in the widget tree.
  ///
  /// This method throws when it is called during redirects.
  GoRouter get router => GoRouter.of(this);

  //#region Instance methods

  /// Returns true if the path exists in the current stack.
  bool pathExists(String path) {
    for (final match in router.routerDelegate.currentConfiguration.matches) {
      if (match is RouteMatch) {
        if (match.route.path == path) {
          return true;
        }
      } else if (match is ImperativeRouteMatch &&
          match.route.path.contains(path)) {
        return true;
      }
    }

    return false;
  }

  //#endregion
}
