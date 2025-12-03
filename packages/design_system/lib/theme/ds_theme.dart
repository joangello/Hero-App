import 'package:flutter/material.dart';

import '../colors/ds_colors.dart';
import '../extensions/extensions.dart';
import '../typography/ds_text_style.dart';
import 'extensions/extensions.dart';
import 'theme.dart';

/// Defines the theme for the DS UI Kit.
class DSTheme {
  //#region Initializer

  /// {@macro ds_theme}
  DSTheme({
    DSColorScheme? colorScheme,
    this.radiusTheme = const DSRadiusTheme(),
    this.sizeTheme = const DSSizeTheme(),
  }) : colorScheme = colorScheme ?? DSColorScheme.current();

  //#endregion

  //#region Properties

  /// A concrete implementation that defines custom additions to the
  /// [App] [ThemeData] object.
  final DSColorScheme colorScheme;

  /// A concrete implementation that defines custom additions to the
  /// [App] [ThemeData] object.
  final DSRadiusTheme radiusTheme;

  /// A concrete implementation that defines custom additions to the
  /// [App] [ThemeData] object.
  final DSSizeTheme sizeTheme;

  //#endregion

  //#region Getters

  /// Default [ThemeData] for App UI in light mode.
  ThemeData get themeData {
    return ThemeData(
      appBarTheme: _appBarTheme,
      brightness: Brightness.light,
      cardTheme: _cardTheme,
      checkboxTheme: _checkboxTheme,
      colorScheme: _colorScheme,
      datePickerTheme: _datePickerTheme,
      dialogTheme: _dialogTheme,
      disabledColor: _disabledColor,
      iconTheme: _iconTheme,
      listTileTheme: _listTileThemeData,
      primaryColor: Colors.transparent,
      navigationRailTheme: _navigationRailThemeData,
      radioTheme: _radioTheme,
      scaffoldBackgroundColor: colorScheme.neutral.shade95,
      snackBarTheme: _snackBarTheme,
      textButtonTheme: _textButtonTheme,
      textTheme: _textTheme,
      dividerTheme: DividerThemeData(
        color: DSColorScheme.current().neutral.shade90,
        space: 1,
      ),
      extensions: [colorScheme, radiusTheme, sizeTheme],
    );
  }

  /// Default [ThemeData] for App UI in dark mode.
  ///
  /// This theme starts from the light theme configuration and adjusts
  /// the most relevant colors to provide a dark appearance while
  /// keeping the same design language (primary, secondary, etc.).
  ThemeData get darkThemeData {
    final base = themeData;
    final darkBackground = colorScheme.neutral.shade5;
    final darkSurface = colorScheme.neutral.shade10;
    final darkOnSurface = colorScheme.neutral.shade90;

    return base.copyWith(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: base.colorScheme.copyWith(
        brightness: Brightness.dark,
        surface: darkSurface,
        onSurface: darkOnSurface,
      ),
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: darkSurface,
        elevation: 0.5,
        iconTheme: base.iconTheme.copyWith(color: darkOnSurface),
        titleTextStyle: base.textTheme.titleMedium?.copyWith(
          color: darkOnSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: base.cardTheme.copyWith(
        color: darkSurface,
        shadowColor: Colors.black.withValues(alpha: 0.6),
      ),
      iconTheme: base.iconTheme.copyWith(color: colorScheme.neutral.shade80),
      textTheme: base.textTheme.apply(
        bodyColor: darkOnSurface,
        displayColor: darkOnSurface,
      ),
      snackBarTheme: base.snackBarTheme.copyWith(
        backgroundColor: darkSurface,
        contentTextStyle: base.textTheme.labelSmall?.copyWith(
          color: darkOnSurface,
        ),
      ),
      dividerTheme: base.dividerTheme.copyWith(
        color: colorScheme.neutral.shade30,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: colorScheme.primary.shade40,
        iconTheme: WidgetStatePropertyAll(
          base.iconTheme.copyWith(color: darkOnSurface),
        ),
        labelTextStyle: WidgetStatePropertyAll(
          base.textTheme.labelMedium?.copyWith(
            color: darkOnSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  //#endregion

  //#region Static properties

  /// Returns the disabled color for the current theme.
  static final Color _disabledColor = DSColors.grey.shade60;

  /// Returns the opacity for disabled components.
  static const double _opacity = 0.24;

  //#endregion

  //#region Private getters

  /// Returns the custom theme for the app bar.
  ///
  /// This theme Overrides the default values of visual
  /// properties for descendant [AppBar] widgets.
  AppBarTheme get _appBarTheme {
    return AppBarTheme(
      backgroundColor: Colors.white,
      centerTitle: false,
      elevation: 0.5,
      iconTheme: _iconTheme,
      titleTextStyle: _textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// Defines default property values for descendant [Card] widgets.
  CardThemeData get _cardTheme {
    return CardThemeData(
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(radiusTheme.sm)),
        side: BorderSide(color: colorScheme.neutral.shade80),
      ),
    );
  }

  /// Returns the effective color scheme based on the current [ThemeMode].
  ColorScheme get _colorScheme {
    return ColorScheme.light(
      primary: colorScheme.primary,
      onPrimary: colorScheme.primary.shade100,
      secondary: colorScheme.secondary,
      onSecondary: colorScheme.secondary.shade100,
      tertiary: colorScheme.tertiary,
      onTertiary: colorScheme.tertiary.shade100,
      error: colorScheme.error,
      onError: colorScheme.error.shade100,
      scrim: colorScheme.neutral.shade0,
      shadow: colorScheme.neutral.shade0,
    );
  }

  /// Returns the custom theme for checkboxes.
  ///
  /// This theme defines the visual properties of checkboxes,
  /// such as the border, fill color, and shape.
  CheckboxThemeData get _checkboxTheme {
    return CheckboxThemeData(
      splashRadius: 0,
      checkColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return states.contains(WidgetState.selected)
              ? _colorScheme.surface.withValues(alpha: 0.5)
              : Colors.transparent;
        }

        if (states.contains(WidgetState.selected)) {
          return _colorScheme.surface;
        }

        return Colors.transparent;
      }),
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return states.contains(WidgetState.selected)
              ? DSColorScheme.current().secondaryTextColor
              : _colorScheme.surface;
        }

        if (states.contains(WidgetState.error) &&
            states.contains(WidgetState.selected)) {
          return _colorScheme.error;
        }

        if (states.contains(WidgetState.selected)) {
          return _colorScheme.primary;
        }

        return Colors.transparent;
      }),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusTheme.x21),
      ),
      side: WidgetStateBorderSide.resolveWith((states) {
        var color = colorScheme.neutral.shade60;

        if (states.contains(WidgetState.disabled)) {
          color = _disabledColor;
        } else if (states.contains(WidgetState.error)) {
          color = _colorScheme.error;
        } else if (states.contains(WidgetState.selected)) {
          color = _colorScheme.primary;
        }

        return BorderSide(color: color, width: 1.5);
      }),
    );
  }

  /// Defines a theme for [Dialog] widgets.
  DialogThemeData get _dialogTheme {
    return DialogThemeData(
      backgroundColor: _colorScheme.surface,
      surfaceTintColor: _colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
    );
  }

  /// Returns the custom theme for date pickers.
  ///
  /// This theme defines the visual properties of date pickers,
  /// such as the button's style, foreground color and background color.
  DatePickerThemeData get _datePickerTheme {
    return DatePickerThemeData(
      dividerColor: _colorScheme.surfaceDim,
      headerBackgroundColor: _colorScheme.surface,
      headerForegroundColor: colorScheme.primaryTextColor,
      headerHelpStyle: _textTheme.bodyLarge,
      surfaceTintColor: _colorScheme.surface,
      weekdayStyle: _textTheme.bodyMedium,
      yearStyle: _textTheme.bodyMedium,
      yearForegroundColor: WidgetStatePropertyAll(colorScheme.primaryTextColor),
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return _disabledColor;
        }

        if (states.contains(WidgetState.selected)) {
          return _colorScheme.surface;
        }

        return colorScheme.primaryTextColor;
      }),
    );
  }

  /// Returns the custom theme for icons.
  ///
  /// This theme defines the color of icons based on the current theme mode.
  /// In dark mode, icons are displayed with a white color, while in light mode,
  /// icons are displayed with a gray color.
  IconThemeData get _iconTheme {
    return IconThemeData(color: colorScheme.neutral.shade30);
  }

  /// Used with [ListTileTheme] to define default property values for
  /// descendant [ListTile] widgets, as well as classes that build
  /// [ListTile]s.
  ListTileThemeData get _listTileThemeData {
    return ListTileThemeData(
      horizontalTitleGap: 0,
      contentPadding: EdgeInsets.symmetric(
        vertical: DSSpacingTheme.current().lg,
      ),
    );
  }

  /// Defines default property values for descendant [NavigationRail]
  /// widgets.
  NavigationRailThemeData get _navigationRailThemeData {
    return NavigationRailThemeData(
      backgroundColor: _colorScheme.surface,
      elevation: 0,
      groupAlignment: -1,
      indicatorColor: Colors.white,
      indicatorShape: const StadiumBorder(),
      labelType: NavigationRailLabelType.none,
      minExtendedWidth: 256,
      minWidth: 80,
      selectedIconTheme: IconThemeData(
        size: 24,
        color: _colorScheme.onSecondaryContainer,
      ),
      selectedLabelTextStyle: _textTheme.labelLarge!.copyWith(
        color: colorScheme.primary,
        fontWeight: FontWeight.w600,
      ),
      unselectedIconTheme: IconThemeData(
        size: 24,
        color: _colorScheme.onSurfaceVariant,
      ),
      unselectedLabelTextStyle: _textTheme.labelLarge!.copyWith(
        color: colorScheme.secondary.shade0,
        fontWeight: FontWeight.w600,
      ),
      useIndicator: false,
    );
  }

  /// Defines default property values for descendant [Radio] widgets.
  ///
  /// Descendant widgets obtain the current [RadioThemeData] object using
  /// `RadioTheme.of(context)`. Instances of [RadioThemeData] can be customized
  /// with [RadioThemeData.copyWith].
  RadioThemeData get _radioTheme {
    return RadioThemeData(
      fillColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return states.contains(WidgetState.selected)
              ? _colorScheme.primary.withValues(alpha: _opacity)
              : _disabledColor;
        }

        if (states.contains(WidgetState.error)) {
          return _colorScheme.error;
        }

        if (states.contains(WidgetState.selected)) {
          return _colorScheme.primary;
        }

        return colorScheme.secondaryTextColor;
      }),
    );
  }

  /// Returns the custom theme for snack bars.
  ///
  /// This theme defines the visual properties of snack bars,
  /// such as the background color, behavior, elevation,
  /// content text style, and shape.
  SnackBarThemeData get _snackBarTheme {
    return SnackBarThemeData(
      backgroundColor: _colorScheme.surface,
      behavior: SnackBarBehavior.floating,
      closeIconColor: _iconTheme.color,
      contentTextStyle: _textTheme.labelSmall,
      elevation: 0,
      shape: BeveledRectangleBorder(
        borderRadius: BorderRadius.circular(radiusTheme.md),
      ),
    );
  }

  /// Returns the custom theme for text buttons.
  ///
  /// This theme defines the visual properties of text buttons,
  /// such as the button's style, background color, minimum size,
  /// and text style. The background color is determined based on
  /// the current theme mode.
  TextButtonThemeData get _textButtonTheme {
    return TextButtonThemeData(
      style: ButtonStyle(
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        minimumSize: WidgetStatePropertyAll(Size(sizeTheme.x9, sizeTheme.xxlg)),
        backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return _disabledColor;
          }

          if (states.contains(WidgetState.hovered)) {
            return colorScheme.primary.shade60;
          }

          if (states.contains(WidgetState.pressed)) {
            return colorScheme.primary.shade40;
          }

          return colorScheme.primary.shade50;
        }),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        textStyle: WidgetStatePropertyAll(
          _textTheme.bodyMedium?.copyWith(
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// Returns the custom text theme for the application.
  ///
  /// This theme defines the visual properties of text across
  /// different text styles, such as body text, display text,
  /// headlines, labels, and titles. The colors for the text
  /// styles are determined based on the current theme mode.
  TextTheme get _textTheme {
    return TextTheme(
      bodyLarge: DSTextStyle.bodyLarge,
      bodyMedium: DSTextStyle.bodyMedium,
      bodySmall: DSTextStyle.bodySmall,
      displayLarge: DSTextStyle.displayLarge,
      displayMedium: DSTextStyle.displayMedium,
      displaySmall: DSTextStyle.displaySmall,
      headlineLarge: DSTextStyle.headlineLarge,
      headlineMedium: DSTextStyle.headlineMedium,
      headlineSmall: DSTextStyle.headlineSmall,
      labelLarge: DSTextStyle.labelLarge,
      labelMedium: DSTextStyle.labelMedium,
      labelSmall: DSTextStyle.labelSmall,
      titleLarge: DSTextStyle.titLarge,
      titleMedium: DSTextStyle.titleMedium,
      titleSmall: DSTextStyle.titleSmall,
    );
  }

  //#endregion
}
