// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

/// {@template ds_size_theme}
/// DS Size Theme Definitions.
/// {@endtemplate}
class DSSizeTheme extends ThemeExtension<DSSizeTheme> {
  /// {@macro ds_size_theme}
  const DSSizeTheme({this.sizeUnit = 4});

  //#region Properties

  /// The default unit of size
  final double sizeUnit;

  //#endregion

  /// xs size value (2pt)
  double get xxs => 0.5 * sizeUnit;

  /// xs size value (4pt)
  double get xs => sizeUnit;

  /// sm size value (8pt)
  double get sm => 2 * sizeUnit;

  /// md size value (12pt)
  double get md => 3 * sizeUnit;

  /// lg size value (16pt)
  double get lg => 4 * sizeUnit;

  /// xlg size value (20pt)
  double get xlg => 5 * sizeUnit;

  /// xxxlg size value (24pt)
  double get xxlg => 6 * sizeUnit;

  /// xxxxlg size value (28pt)
  double get xxxlg => 7 * sizeUnit;

  /// xxxxlg size value (32pt)
  double get xxxxlg => 8 * sizeUnit;

  /// x9 size value (36pt)
  double get x9 => 9 * sizeUnit;

  /// x10 size value (40pt)
  double get x10 => 10 * sizeUnit;

  /// x11 size value (44pt)
  double get x11 => 11 * sizeUnit;

  /// x12 size value (48pt)
  double get x12 => 12 * sizeUnit;

  /// x13 size value (52pt)
  double get x13 => 13 * sizeUnit;

  /// x14 size value (56pt)
  double get x14 => 14 * sizeUnit;

  /// x15 size value (60pt)
  double get x15 => 15 * sizeUnit;

  /// x16 size value (64pt)
  double get x16 => 16 * sizeUnit;

  /// x17 size value (68pt)
  double get x17 => 17 * sizeUnit;

  /// x18 size value (72pt)
  double get x18 => 18 * sizeUnit;

  /// x19 size value (76pt)
  double get x19 => 19 * sizeUnit;

  /// x20 size value (80pt)
  double get x20 => 20 * sizeUnit;

  /// x21 size value (84pt)
  double get x21 => 21 * sizeUnit;

  /// x22 size value (88pt)
  double get x22 => 22 * sizeUnit;

  /// x23 size value (92pt)
  double get x23 => 23 * sizeUnit;

  /// x24 size value (96pt)
  double get x24 => 24 * sizeUnit;

  /// x25 size value (100pt)
  double get x25 => 25 * sizeUnit;

  /// x26 size value (104pt)
  double get x26 => 26 * sizeUnit;

  /// x27 size value (108pt)
  double get x27 => 27 * sizeUnit;

  /// x28 size value (112pt)
  double get x28 => 28 * sizeUnit;

  /// x29 size value (116pt)
  double get x29 => 29 * sizeUnit;

  /// x30 size value (120pt)
  double get x30 => 30 * sizeUnit;

  //#region Instance methods

  /// Calculates a value based on a given multiplier and the [sizeUnit].
  ///
  /// This function multiplies the [sizeUnit] by the provided [multiplier] to
  /// calculate a scaled value.
  double x(double multiplier) {
    return sizeUnit * multiplier;
  }

  //#endregion

  //#region ThemeExtension

  /// Creates a copy of this theme extension with the given fields
  /// replaced by the non-null parameter values.
  @override
  ThemeExtension<DSSizeTheme> copyWith({double? sizeUnit}) {
    return DSSizeTheme(sizeUnit: sizeUnit ?? this.sizeUnit);
  }

  /// Linearly interpolate with another [ThemeExtension] object.
  @override
  ThemeExtension<DSSizeTheme> lerp(
    ThemeExtension<DSSizeTheme>? other,
    double t,
  ) {
    if (other is! DSSizeTheme) return this;
    return DSSizeTheme(sizeUnit: other.sizeUnit);
  }

  //#endregion
}
