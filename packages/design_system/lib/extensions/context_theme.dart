// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

/// An extension on [BuildContext] that provides easy access to the current
/// theme.
///
/// This extension adds a convenient getter to [BuildContext] to retrieve the
/// [ThemeData] associated with the current context.
extension ContextTheme on BuildContext {
  /// Returns the current [ThemeData] for the [BuildContext].
  ThemeData get theme => Theme.of(this);
}
