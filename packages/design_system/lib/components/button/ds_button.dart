// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../../generated/fonts.gen.dart';

/// Provides different button size options for use in UI components.
enum DSButtonSize {
  /// - `extraLarge`: Represents a extra-large-sized button.
  extraLarge,

  /// - `large`: Represents a large-sized button.
  large,

  /// - `medium`: Represents a medium-sized button.
  medium,

  /// - `small`: Represents a small-sized button.
  small,

  /// - `stretch`: Represents a button that stretches to fill available space.
  strech,
}

/// Extension on [DSButtonSize] to provide additional functionality.
///
/// The [DSButtonSizeX] extension adds utility methods to the
/// [DSButtonSize] enum, allowing for more convenient access to size-related
/// values like font size.
extension DSButtonSizeX on DSButtonSize {
  /// Returns the appropriate font size based on the current [DSButtonSize].
  ///
  /// Determines the font size by evaluating the current [DSButtonSize] and
  /// returning the corresponding size from the theme's. It utilizes the
  /// context's theme to access the predefined size values.
  double getFontSize(BuildContext context) {
    switch (this) {
      case DSButtonSize.extraLarge:
      case DSButtonSize.large:
      case DSButtonSize.strech:
        return context.theme.sizeTheme.x(3.5);

      case DSButtonSize.medium:
      case DSButtonSize.small:
        return context.theme.sizeTheme.md;
    }
  }

  /// Returns the appropriate [Size] based on the current [DSButtonSize].
  ///
  /// This method determines the width and height of a button by evaluating the
  /// current [DSButtonSize] and returning the corresponding size
  /// from the theme's. It uses the context's theme to
  /// access the predefined size values.
  Size getSize(BuildContext context) {
    switch (this) {
      case DSButtonSize.extraLarge:
        return Size(context.theme.sizeTheme.x27, context.theme.sizeTheme.x12);
      case DSButtonSize.large:
        return Size(context.theme.sizeTheme.x24, context.theme.sizeTheme.x10);
      case DSButtonSize.medium:
        return Size(
          context.theme.sizeTheme.x20,
          context.theme.sizeTheme.xxxxlg,
        );

      case DSButtonSize.small:
        return Size(context.theme.sizeTheme.x18, context.theme.sizeTheme.xlg);
      case DSButtonSize.strech:
        return Size(double.infinity, context.theme.sizeTheme.x11);
    }
  }
}

/// {@template ds_button_style}
/// An abstract class that defines the blueprint for custom elevated button
/// styles in the design system.
///
/// Classes that implement [DSButtonStyle] are responsible for building
/// and returning a styled button widget based on the provided configuration.
/// {@endtemplate}
abstract class DSButtonStyle {
  //#region Static Properties

  /// A concrete implementation of the [DSButtonStyle] for primary elevated
  /// buttons.
  static const DSButtonStyle primary = PrimaryButtonStyle();

  /// A concrete implementation of the [DSButtonStyle] for secondary
  /// elevated buttons.
  static const DSButtonStyle secondary = SecondaryButtonStyle();

  /// A concrete implementation of the [DSButtonStyle] for tertiary elevated
  /// buttons.
  static const DSButtonStyle tertiary = TertiaryButtonStyle();

  /// A concrete implementation of the [DSButtonStyle] for quaternary
  /// elevated buttons.
  static const DSButtonStyle quaternary = QuaternaryElevatedButtonStyle();

  //#endregion

  //#region Instance methods

  /// Builds a button style with the given context.
  ButtonStyle build(BuildContext context);

  //#endregion
}

/// {@template primary_button_style}
/// A concrete implementation of the [DSButtonStyle] for primary elevated
/// buttons in the design system.
///
/// This class defines the specific styles and behaviors for primary elevated
/// buttons, including background color, foreground color, border, and text
/// style based on different widget states (e.g., hovered, pressed, disabled).
/// {@endtemplate}
final class PrimaryButtonStyle implements DSButtonStyle {
  //#region Initializer

  /// {@macro primary_button_style}
  const PrimaryButtonStyle();

  //#endregion

  //#region DSButtonStyle

  @override
  ButtonStyle build(BuildContext context) {
    return ButtonStyle(
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? context.theme.dsColorScheme.neutral.shade80
            : context.theme.dsColorScheme.primary.shade50;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? context.theme.disabledColor
            : context.theme.colorScheme.surface;
      }),
      minimumSize: WidgetStatePropertyAll(
        Size(context.theme.sizeTheme.x9, context.theme.sizeTheme.xxlg),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.transparent;
        }

        if (states.contains(WidgetState.hovered)) {
          return context.theme.dsColorScheme.primary.shade60;
        }

        if (states.contains(WidgetState.pressed)) {
          return context.theme.dsColorScheme.primary.shade40;
        }

        return context.theme.dsColorScheme.primary.shade50;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        final colorScheme = context.theme.dsColorScheme;

        if (states.contains(WidgetState.disabled)) {
          return BorderSide(color: colorScheme.neutral.shade80);
        }

        if (states.contains(WidgetState.pressed)) {
          return BorderSide(color: colorScheme.primary.shade40);
        }

        if (states.contains(WidgetState.hovered)) {
          return BorderSide(color: colorScheme.primary.shade60);
        }

        return BorderSide(color: colorScheme.primary.shade50);
      }),
      textStyle: WidgetStatePropertyAll(
        context.theme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  //#endregion
}

/// {@template secondary_button_style}
/// A concrete implementation of the [DSButtonStyle] for secondary elevated
/// buttons in the design system.
///
/// This class defines the specific styles and behaviors for secondary elevated
/// buttons, including background color, foreground color, border, and text
/// style based on different widget states (e.g., hovered, pressed, disabled).
/// {@endtemplate}
final class SecondaryButtonStyle implements DSButtonStyle {
  //#region Initializer

  /// {@macro secondary_button_style}
  const SecondaryButtonStyle();

  //#endregion

  //#region DSButtonStyle

  @override
  ButtonStyle build(BuildContext context) {
    return ButtonStyle(
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      backgroundColor: WidgetStateColor.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? context.theme.dsColorScheme.neutral.shade80
            : context.theme.dsColorScheme.secondary.shade10;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? context.theme.disabledColor
            : context.theme.dsColorScheme.secondary.shade100;
      }),
      minimumSize: WidgetStatePropertyAll(
        Size(context.theme.sizeTheme.x9, context.theme.sizeTheme.xxlg),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.transparent;
        }

        if (states.contains(WidgetState.hovered)) {
          return context.theme.dsColorScheme.secondary.shade20;
        }

        if (states.contains(WidgetState.pressed)) {
          return context.theme.dsColorScheme.secondary.shade5;
        }

        return context.theme.dsColorScheme.secondary.shade10;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        final colorScheme = context.theme.dsColorScheme;

        if (states.contains(WidgetState.disabled)) {
          return BorderSide(color: colorScheme.neutral.shade80);
        }

        if (states.contains(WidgetState.pressed)) {
          return BorderSide(color: colorScheme.secondary.shade5);
        }

        if (states.contains(WidgetState.hovered)) {
          return BorderSide(color: colorScheme.secondary.shade20);
        }

        return BorderSide(color: colorScheme.secondary.shade10);
      }),
      textStyle: WidgetStatePropertyAll(
        context.theme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  //#endregion
}

/// {@template tertiary_button_style}
/// A concrete implementation of the [DSButtonStyle] for tertiary elevated
/// buttons in the design system.
///
/// This class defines the specific styles and behaviors for tertiary elevated
/// buttons, including background color, foreground color, border, and text
/// style based on different widget states (e.g., hovered, pressed, disabled).
/// {@endtemplate}
final class TertiaryButtonStyle implements DSButtonStyle {
  //#region Initializer

  /// {@macro tertiary_button_style}
  const TertiaryButtonStyle();

  //#endregion

  //#region DSButtonStyle

  @override
  ButtonStyle build(BuildContext context) {
    return ButtonStyle(
      backgroundColor: WidgetStateColor.transparent,
      elevation: const WidgetStatePropertyAll(0),
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return context.theme.disabledColor;
        }

        if (states.contains(WidgetState.pressed) ||
            states.contains(WidgetState.hovered)) {
          return context.theme.colorScheme.surface;
        }

        return context.theme.dsColorScheme.primaryTextColor;
      }),
      minimumSize: WidgetStatePropertyAll(
        Size(context.theme.sizeTheme.x9, context.theme.sizeTheme.xxlg),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return context.theme.dsColorScheme.neutral.shade5;
        }

        if (states.contains(WidgetState.hovered)) {
          return context.theme.dsColorScheme.neutral.shade10;
        }

        return Colors.transparent;
      }),
      splashFactory: NoSplash.splashFactory,
      side: WidgetStateProperty.resolveWith((states) {
        final colorScheme = context.theme.dsColorScheme;

        if (states.contains(WidgetState.disabled)) {
          return BorderSide(color: context.theme.disabledColor);
        }

        if (states.contains(WidgetState.pressed)) {
          return BorderSide(color: colorScheme.secondary.shade5);
        }

        if (states.contains(WidgetState.hovered)) {
          return BorderSide(color: colorScheme.neutral.shade10);
        }

        return BorderSide(color: colorScheme.neutral.shade80);
      }),
      textStyle: WidgetStatePropertyAll(
        context.theme.textTheme.labelLarge?.copyWith(
          fontFamily: FontFamily.interSemiBold,
        ),
      ),
    );
  }

  //#endregion
}

/// {@template quaternary_elevated_button_style}
/// A concrete implementation of the [DSButtonStyle] for quaternary elevated
/// buttons in the design system.
///
/// This class defines the specific styles and behaviors for quaternary elevated
/// buttons, including background color, foreground color, border, and text
/// style based on different widget states (e.g., hovered, pressed, disabled).
/// {@endtemplate}
final class QuaternaryElevatedButtonStyle implements DSButtonStyle {
  //#region Initializer

  /// {@macro quaternary_elevated_button_style}
  const QuaternaryElevatedButtonStyle();

  //#endregion

  //#region DSButtonStyle

  @override
  ButtonStyle build(BuildContext context) {
    return ButtonStyle(
      elevation: const WidgetStatePropertyAll(0),
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? context.theme.colorScheme.surface.withValues(alpha: 0.3)
            : context.theme.colorScheme.surface;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? context.theme.disabledColor
            : context.theme.dsColorScheme.primaryTextColor;
      }),
      minimumSize: WidgetStatePropertyAll(
        Size(context.theme.sizeTheme.x9, context.theme.sizeTheme.xxlg),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.hovered)) {
          return context.theme.dsColorScheme.neutral.shade90;
        }

        if (states.contains(WidgetState.pressed)) {
          return context.theme.dsColorScheme.neutral.shade80;
        }

        return Colors.transparent;
      }),
      textStyle: WidgetStatePropertyAll(
        context.theme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  //#endregion
}

/// {@template ds_button}
/// The base [DSButton] class for buttons whose style is defined by a
/// [DSButtonStyle] object.
/// {@endtemplate}
abstract class DSButton extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_button}
  const DSButton({this.onPressed, super.key});

  //#endregion

  //#region Properties

  /// The callback function that is called when the button is pressed.
  final VoidCallback? onPressed;

  //#endregion
}
