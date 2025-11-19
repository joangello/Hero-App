// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

/// Provides convenient getters for accessing
/// specific shades of a [ColorSwatch] by their integer keys.
extension MaterialColorX on ColorSwatch<int> {
  /// Specific shade for the color at key 0
  Color get shade0 => this[0]!;

  /// Specific shade for the color at key 5
  Color get shade5 => this[5]!;

  /// Specific shade for the color at key 10
  Color get shade10 => this[10]!;

  /// Specific shade for the color at key 20
  Color get shade20 => this[20]!;

  /// Specific shade for the color at key 30
  Color get shade30 => this[30]!;

  /// Specific shade for the color at key 40
  Color get shade40 => this[40]!;

  /// Specific shade for the color at key 60
  Color get shade60 => this[60]!;

  /// Specific shade for the color at key 70
  Color get shade70 => this[70]!;

  /// Specific shade for the color at key 80
  Color get shade80 => this[80]!;

  /// Specific shade for the color at key 90
  Color get shade90 => this[90]!;

  /// Specific shade for the color at key 95
  Color get shade95 => this[95]!;
}
