// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

/// {@template ds_spacing_theme}
/// A concrete implementation that defines custom spacing to the
/// [App] [ThemeData] object.
/// {@endtemplate}
class DSSpacingTheme extends ThemeExtension<DSSpacingTheme> {
  //#region Initializers

  /// {@macro ds_spacing_theme}
  DSSpacingTheme({this.sizeUnit = 4});

  /// The default spacing theme
  factory DSSpacingTheme.current() {
    return DSSpacingTheme();
  }

  //#endregion

  //#region Properties

  /// The default unit of size
  final double sizeUnit;

  //#endregion

  /// xs size value (2pt)
  double get xxs => sizeUnit * 0.5;

  /// xs size value (4pt)
  double get xs => sizeUnit;

  /// sm size value (8pt)
  double get sm => sizeUnit * 2;

  /// md size value (12pt)
  double get md => sizeUnit * 3;

  /// lg size value (16pt)
  double get lg => sizeUnit * 4;

  /// xlg size value (20pt)
  double get xlg => sizeUnit * 5;

  /// xxlg size value (24pt)
  double get xxlg => sizeUnit * 6;

  /// xxxlg size value (28pt)
  double get xxxlg => sizeUnit * 7;

  /// x8 size value (32pt)
  double get x8 => sizeUnit * 8;

  /// x9 size value (36pt)
  double get x9 => sizeUnit * 9;

  /// x10 size value (40pt)
  double get x10 => sizeUnit * 10;

  /// x11 size value (44pt)
  double get x11 => sizeUnit * 11;

  /// x12 size value (48pt)
  double get x12 => sizeUnit * 12;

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
  ThemeExtension<DSSpacingTheme> copyWith({double? sizeUnit}) {
    return DSSpacingTheme(sizeUnit: sizeUnit ?? this.sizeUnit);
  }

  /// Linearly interpolate with another [ThemeExtension] object.
  @override
  ThemeExtension<DSSpacingTheme> lerp(
    covariant ThemeExtension<DSSpacingTheme>? other,
    double t,
  ) {
    if (other is! DSSpacingTheme) return this;

    return DSSpacingTheme(sizeUnit: other.sizeUnit);
  }

  //#endregion
}
