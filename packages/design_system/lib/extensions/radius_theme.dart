// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// An extension on [ThemeData] that provides access to the radius theme.
///
/// This extension allows you to access the [DSRadiusTheme]
/// associated with the current [ThemeData]. If the [DSRadiusTheme]
/// is not found, it will return the current default size scheme using
/// [DSRadiusThemeData.current()].
extension DSRadiusThemeData on ThemeData {
  /// Returns the current radius theme for the [ThemeData].
  DSRadiusTheme get radiusTheme {
    return extension<DSRadiusTheme>() ?? const DSRadiusTheme();
  }
}
