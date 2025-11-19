// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/widgets.dart';

import '../generated/fonts.gen.dart';
import '../theme/theme.dart';

/// {@template ds_text_style}
/// DS Text Style Definitions.
/// {@endtemplate}
abstract class DSTextStyle {
  /// Body Large Text Style.
  static TextStyle bodyLarge = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 16,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Body Medium Text Style.
  static TextStyle bodyMedium = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 13,
    fontFamily: FontFamily.interMedium,
    height: 1.4,
    package: 'design_system',
  );

  /// Body Small Text Style.
  static TextStyle bodySmall = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 12,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// DisplayLarge Text Style.
  static TextStyle displayLarge = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 58,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Display Medium Text Style.
  static TextStyle displayMedium = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 44,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Display Small Text Style.
  static TextStyle displaySmall = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 36,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Headline Large Text Style.
  static TextStyle headlineLarge = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 32,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Headline Medium Text Style.
  static TextStyle headlineMedium = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 28,
    fontFamily: FontFamily.interMedium,
    height: 1.2,
    package: 'design_system',
  );

  /// Headline Small Text Style.
  static TextStyle headlineSmall = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 24,
    fontFamily: FontFamily.interMedium,
    height: 1.2,
    package: 'design_system',
  );

  /// Label Large Style.
  static TextStyle labelLarge = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 14,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Label Medium Style.
  static TextStyle labelMedium = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 12,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Label Small Text Style.
  static TextStyle labelSmall = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 11,
    fontFamily: FontFamily.interMedium,
    package: 'design_system',
  );

  /// Title Large Text Style.
  static TextStyle titLarge = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 20,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Title Medium Text Style.
  static TextStyle titleMedium = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 16,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );

  /// Title Small Text Style.
  static TextStyle titleSmall = TextStyle(
    color: DSColorScheme.current().neutral,
    fontSize: 14,
    fontFamily: FontFamily.interMedium,
    height: 1.6,
    package: 'design_system',
  );
}
