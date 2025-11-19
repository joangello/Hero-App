// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

/// Defines the color palette for the DS UI Kit.
abstract class DSColors {
  /// The blue primary color and swatch.
  ///
  /// {@tool snippet}
  ///
  /// ```dart
  /// Icon(
  ///   Icons.widgets,
  ///   color: DSColors.blue[70],
  /// )
  /// ```
  /// {@end-tool}
  ///
  /// See also:
  ///
  ///  * [Theme.of], which allows you to select colors from the current theme
  ///    rather than hard-coding colors in your build methods.
  ///
  /// The `blue` color swatch provides a range of blue shades
  /// suitable for various UI elements.
  static const MaterialColor blue =
      MaterialColor(_bluePrimaryValue, <int, Color>{
        0: Color(0xFF000000),
        5: Color(0xFF0C2945),
        10: Color(0xFF113E63),
        20: Color(0xFF0B5681),
        30: Color(0xFF08669C),
        40: Color(0xFF097DC0),
        50: Color(0xFF159EE2),
        60: Color(0xFF289FEE),
        70: Color(0xFF5BC0FB),
        80: Color(0xFFBCE4FB),
        90: Color(0xFFE1F1FD),
        95: Color(0xFFF1F9FE),
        100: Color(0xFFFFFFFF),
      });
  static const int _bluePrimaryValue = 0xFF34A5EE;

  /// The green primary color and swatch.
  ///
  /// {@tool snippet}
  ///
  /// ```dart
  /// Icon(
  ///   Icons.widgets,
  ///   color: DSColors.green[70],
  /// )
  /// ```
  /// {@end-tool}
  ///
  /// See also:
  ///
  ///  * [Theme.of], which allows you to select colors from the current theme
  ///    rather than hard-coding colors in your build methods.
  ///
  /// The `green` color swatch provides a range of green shades
  /// suitable for various UI elements.
  ///
  static const MaterialColor green =
      MaterialColor(_greenPrimaryValue, <int, Color>{
        0: Color(0xFF000000),
        5: Color(0xFF122B09),
        10: Color(0xFF264517),
        20: Color(0xFF2F5B19),
        30: Color(0xFF387318),
        40: Color(0xFF48961A),
        50: Color(0xFF6BD32A),
        60: Color(0xFF7FD744),
        70: Color(0xFFA1E670),
        80: Color(0xFFC6F1A5),
        90: Color(0xFFE2F8CF),
        95: Color(0xFFF2FCE9),
        100: Color(0xFFFFFFFF),
      });
  static const int _greenPrimaryValue = 0xFFF68C92C;

  /// The grey primary color and swatch.
  ///
  /// {@tool snippet}
  ///
  /// ```dart
  /// Icon(
  ///   Icons.widgets,
  ///   color: DSColors.grey[70],
  /// )
  /// ```
  /// {@end-tool}
  ///
  /// See also:
  ///
  ///  * [Theme.of], which allows you to select colors from the current theme
  ///    rather than hard-coding colors in your build methods.
  ///
  /// The `grey` color swatch provides a range of grey shades
  /// suitable for various UI elements.
  static const MaterialColor grey =
      MaterialColor(_greyPrimaryValue, <int, Color>{
        0: Color(0xFF000000),
        5: Color(0xFF27292B),
        10: Color(0xFF414648),
        20: Color(0xFF515557),
        30: Color(0xFF61676A),
        40: Color(0xFF778082),
        50: Color(0xFFA3ABAD),
        60: Color(0xFFB9BFC0),
        70: Color(0xFFD1D5D6),
        80: Color(0xFFE6E7E8),
        90: Color(0xFFF3F4F4),
        95: Color(0xFFF9F9F9),
        100: Color(0xFFFFFFFF),
      });
  static const int _greyPrimaryValue = 0xFFF788286;

  /// The navy primary color and swatch.
  ///
  /// {@tool snippet}
  ///
  /// ```dart
  /// Icon(
  ///   Icons.widgets,
  ///   color: DSColors.navy[50],
  /// )
  /// ```
  /// {@end-tool}
  ///
  /// See also:
  ///
  ///  * [Theme.of], which allows you to select colors from the current theme
  ///    rather than hard-coding colors in your build methods.
  ///
  /// The `navy` color swatch provides a range of navy shades
  /// suitable for various UI elements.
  static const MaterialColor navy =
      MaterialColor(_navyPrimaryValue, <int, Color>{
        0: Color(0xFF000000),
        5: Color(0xFF0A121A),
        10: Color(0xFF111A25),
        20: Color(0xFF15283D),
        30: Color(_navyPrimaryValue),
        40: Color(0xFF234265),
        50: Color(0xFF2E5078),
        60: Color(0xFF3A6290),
        70: Color(0xFF4676AD),
        80: Color(0xFF92BFF2),
        90: Color(0xFF9ECDFF),
        95: Color(0xFFD4EBFF),
        100: Color(0xFFFFFFFF),
      });
  static const int _navyPrimaryValue = 0xFFF113E63;

  /// The red primary color and swatch.
  ///
  /// {@tool snippet}
  ///
  /// ```dart
  /// Icon(
  ///   Icons.widgets,
  ///   color: DSColors.red[50],
  /// )
  /// ```
  /// {@end-tool}
  ///
  /// See also:
  ///
  ///  * [Theme.of], which allows you to select colors from the current theme
  ///    rather than hard-coding colors in your build methods.
  ///
  /// The `red` color swatch provides a range of red shades
  /// suitable for various UI elements.
  static const MaterialColor red = MaterialColor(_redPrimaryValue, <int, Color>{
    0: Color(0xFF000000),
    5: Color(0xFF2D0001),
    10: Color(0xFF410002),
    20: Color(0xFF690005),
    30: Color(0xFF93000A),
    40: Color(0xFFB81F1E),
    50: Color(_redPrimaryValue),
    60: Color(0xFFFF5449),
    70: Color(0xFFFF897D),
    80: Color(0xFFFFB4AB),
    90: Color(0xFFFFDAD6),
    95: Color(0xFFFFEDEA),
    100: Color(0xFFFFFFFF),
  });
  static const int _redPrimaryValue = 0xFFFDB3A33;
}
