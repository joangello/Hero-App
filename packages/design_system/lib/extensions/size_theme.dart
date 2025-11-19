// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// An extension on [ThemeData] that provides access to the size theme.
///
/// This extension allows you to access the [DSSizeTheme]
/// associated with the current [ThemeData]. If the [DSSizeTheme]
/// is not found, it will return the current default size theme using
/// [DSSizeTheme.current()].
extension DSSizeThemeData on ThemeData {
  /// Returns the current size theme for the [ThemeData].
  DSSizeTheme get sizeTheme {
    return extension<DSSizeTheme>() ?? const DSSizeTheme();
  }
}
