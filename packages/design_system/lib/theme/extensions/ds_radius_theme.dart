// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

/// {@template kounty_radius_theme}
/// A concrete implementation that defines custom radius to the
/// [App] [ThemeData] object.
/// {@endtemplate}
class DSRadiusTheme extends ThemeExtension<DSRadiusTheme> {
  //#region Initializers

  /// {@macro ds_radius_theme}
  const DSRadiusTheme({this.sizeUnit = 16});

  //#endregion

  //#region Properties

  /// The default unit of size
  final double sizeUnit;

  //#endregion

  /// xs size value (2pt)
  double get xxs => sizeUnit * 0.125;

  /// xs size value (4pt)
  double get xs => sizeUnit * 0.25;

  /// sm size value (8pt)
  double get sm => sizeUnit * 0.5;

  /// md size value (12pt)
  double get md => sizeUnit * 0.75;

  /// lg size value (16pt)
  double get lg => sizeUnit * 1;

  /// xlg size value (20pt)
  double get xlg => sizeUnit * 1.25;

  /// xxlg size value (24pt)
  double get xxlg => sizeUnit * 1.5;

  /// xxxlg size value (28pt)
  double get xxxlg => sizeUnit * 1.75;

  /// x21 size value (100pt)
  double get x21 => sizeUnit * 6.25;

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
  ThemeExtension<DSRadiusTheme> copyWith({double? sizeUnit}) {
    return DSRadiusTheme(sizeUnit: sizeUnit ?? this.sizeUnit);
  }

  /// Linearly interpolate with another [ThemeExtension] object.
  @override
  ThemeExtension<DSRadiusTheme> lerp(
    covariant ThemeExtension<DSRadiusTheme>? other,
    double t,
  ) {
    if (other is! DSRadiusTheme) return this;

    return DSRadiusTheme(sizeUnit: other.sizeUnit);
  }

  //#endregion
}
