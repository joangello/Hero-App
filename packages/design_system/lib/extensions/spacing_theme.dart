// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// An extension on [ThemeData] that provides access to the size theme.
///
/// This extension allows you to access the [DSSpacingTheme]
/// associated with the current [ThemeData]. If the [DSSpacingTheme]
/// is not found, it will return the current default size theme using
/// [DSSpacingTheme.current()].
extension DSSpacingThemeData on ThemeData {
  /// Returns the current ds spacing theme for the [ThemeData].
  DSSpacingTheme get spacingTheme {
    return extension<DSSpacingTheme>() ?? DSSpacingTheme.current();
  }
}
