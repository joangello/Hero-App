// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../colors/ds_colors.dart';
import '../../extensions/extensions.dart';

/// {@template ds_color_scheme}
/// A concrete implementation that defines custom additions to the
/// [App] [ThemeData] object.
/// {@endtemplate}
class DSColorScheme extends ThemeExtension<DSColorScheme> {
  //#region Initializers

  /// {@macro ds_color_scheme}
  const DSColorScheme({
    required this.primary,
    required this.secondary,
    required this.error,
    required this.tertiary,
    required this.neutral,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.tertiaryTextColor,
  });

  /// The default color extension
  factory DSColorScheme.current() {
    return DSColorScheme(
      error: DSColors.red,
      neutral: DSColors.grey,
      primary: DSColors.green,
      secondary: DSColors.blue,
      tertiary: DSColors.navy,
      primaryTextColor: DSColors.grey.shade5,
      secondaryTextColor: DSColors.grey.shade30,
      tertiaryTextColor: DSColors.grey.shade50,
    );
  }

  //#endregion

  /// The color to use for input validation errors, e.g. for
  /// [InputDecoration.errorText].
  final MaterialColor error;

  /// A neutral color used to balance out the overall color scheme,
  /// often applied to backgrounds, borders, or text to create a
  /// sense of calmness and clarity without overpowering other colors.
  final MaterialColor neutral;

  /// The color displayed most frequently across
  /// your app’s screens and components.
  final MaterialColor primary;

  /// The primary color for the text.
  final Color primaryTextColor;

  /// An accent color used for less prominent components in the UI, such as
  /// filter chips, while expanding the opportunity for color expression.
  final MaterialColor secondary;

  /// A variant color for texts which it's content
  /// needs less attention.
  final Color secondaryTextColor;

  /// A tertiary color that provides additional accenting,
  /// used for highlighting less critical UI elements or
  /// for creating more visual depth and variety.
  final MaterialColor tertiary;

  /// A variant color for texts which it's content
  /// needs less attention than a secondary.
  final Color tertiaryTextColor;

  //#region ThemeExtension

  /// Creates a copy of this theme extension with the given fields
  /// replaced by the non-null parameter values.
  @override
  ThemeExtension<DSColorScheme> copyWith({
    MaterialColor? error,
    MaterialColor? neutral,
    MaterialColor? primary,
    Color? primaryTextColor,
    MaterialColor? secondary,
    Color? secondaryTextColor,
    MaterialColor? tertiary,
    Color? tertiaryTextColor,
  }) {
    return DSColorScheme(
      error: error ?? this.error,
      neutral: neutral ?? this.neutral,
      primary: primary ?? this.primary,
      primaryTextColor: primaryTextColor ?? this.primaryTextColor,
      secondary: secondary ?? this.secondary,
      secondaryTextColor: secondaryTextColor ?? this.secondaryTextColor,
      tertiary: tertiary ?? this.tertiary,
      tertiaryTextColor: tertiaryTextColor ?? this.tertiaryTextColor,
    );
  }

  /// Linearly interpolate with another [ThemeExtension] object.
  @override
  ThemeExtension<DSColorScheme> lerp(
    covariant ThemeExtension<DSColorScheme>? other,
    double t,
  ) {
    if (other is! DSColorScheme) return this;

    return DSColorScheme(
      error: other.error,
      neutral: other.neutral,
      primary: other.primary,
      primaryTextColor:
          Color.lerp(primaryTextColor, other.primaryTextColor, t) ??
              primaryTextColor,
      secondary: other.secondary,
      secondaryTextColor:
          Color.lerp(secondaryTextColor, other.secondaryTextColor, t) ??
              secondaryTextColor,
      tertiary: other.tertiary,
      tertiaryTextColor:
          Color.lerp(tertiaryTextColor, other.tertiaryTextColor, t) ??
              tertiaryTextColor,
    );
  }

  //#endregion
}
