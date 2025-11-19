// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../../generated/fonts.gen.dart';

/// Defines the visual style variants for a Tab Button.
enum TabButtonVariant {
  /// Primary style.
  primary,

  /// Secondary style
  secondary,
}

/// {@template ds_tab_button}
/// A customizable tab button component.
///
/// [DSTabButton] is a button designed for tab navigation, supporting
/// different visual styles and selection states.
///
/// It can display text, icons, or a combination of both. When isSelected is
/// true, it reflects the active tab state. The button's appearance can be
/// customized based on different states (hover, pressed, selected).
///
/// If the [onPressed] callback is null, then the button will be disabled and
/// will not react to touch.
///
/// This widget builds a subclass of [ButtonStyleButton], removing the need
/// for a [Material] ancestor in Material Design 3.
///
/// Example usage:
///
/// ```dart
/// DSTabButton<String>(
///   'Overview',
///   groupValue: selectedTab,
///   value: 'overview',
///   onChanged: (value) {
///     setState(() {
///       selectedTab = value;
///     });
///   },
/// )
/// ```
///
/// {@endtemplate}
class DSTabButton<T> extends ButtonStyleButton {
  //#region Initializer

  /// {@macro ds_tab_button}
  factory DSTabButton(
    String title, {
    required T groupValue,
    required T value,
    required ValueChanged<T>? onPressed,
    TabButtonVariant variant = TabButtonVariant.primary,
    Widget? icon,
    IconAlignment iconAlignment = IconAlignment.start,
    Key? key,
  }) {
    final controller = WidgetStatesController(
      value == groupValue ? {WidgetState.selected} : {},
    );

    return DSTabButton._(
      key: key,
      variant: variant,
      onPressed: onPressed != null ? () => onPressed.call(value) : null,
      statesController: controller,
      child: _TabButtonBuilder(
        onDispose: controller.dispose,
        builder: (context) {
          final style = context
              .findAncestorWidgetOfExactType<DSTabButton<T>>()
              ?.defaultStyleOf(context);

          if (style == null) return const SizedBox.shrink();

          final color = style.foregroundColor?.resolve(controller.value);
          final iconSize = style.iconSize?.resolve(controller.value);
          final buttonIcon = SizedBox(
            height: iconSize,
            width: iconSize,
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(color!, BlendMode.srcIn),
              child: icon,
            ),
          );

          return Semantics(
            selected: controller.value.contains(WidgetState.selected),
            child: Row(
              spacing: context.theme.spacingTheme.sm,
              children: [
                if (icon != null && iconAlignment == IconAlignment.start)
                  buttonIcon,
                Text(title),
                if (icon != null && iconAlignment == IconAlignment.end)
                  buttonIcon,
              ],
            ),
          );
        },
      ),
    );
  }

  /// {@macro ds_tab_button}
  const DSTabButton._({
    required this.variant,
    super.onPressed,
    super.statesController,
    super.child,
    super.key,
  }) : super(
          clipBehavior: Clip.none,
          autofocus: false,
          focusNode: null,
          onFocusChange: null,
          onHover: null,
          onLongPress: null,
          style: null,
        );

  //#endregion

  //#region Properties

  /// Defines the visual style variants for the [DSTabButton].
  final TabButtonVariant variant;

  //#endregion

  //#region ButtonStyleButton

  @override
  ButtonStyle defaultStyleOf(BuildContext context) {
    return switch (variant) {
      TabButtonVariant.primary => _PrimaryTabButtonStyle(context),
      TabButtonVariant.secondary => _SecondaryTabButtonStyle(context),
    };
  }

  @override
  ButtonStyle? themeStyleOf(BuildContext context) {
    // * Returns `null` because this button does not rely on the global theme.
    // * Instead,`defaultStyleOf`fully defines the styles based on the variant.
    return null;
  }

  //#endregion
}

class _ButtonStyle extends ButtonStyle {
  //#region Initializer

  const _ButtonStyle(this.context)
      : super(
          animationDuration: kThemeChangeDuration,
          enableFeedback: true,
          alignment: Alignment.center,
        );

  //#endregion

  final BuildContext context;

  //#region ButtonStyle

  @override
  WidgetStateProperty<double>? get elevation {
    return WidgetStatePropertyAll(context.theme.spacingTheme.xxs);
  }

  @override
  WidgetStateProperty<double>? get iconSize {
    return WidgetStatePropertyAll(context.theme.spacingTheme.lg);
  }

  @override
  WidgetStateProperty<Size>? get maximumSize {
    return const WidgetStatePropertyAll(Size.infinite);
  }

  @override
  WidgetStateProperty<Size>? get minimumSize {
    final size = context.theme.sizeTheme.x10;

    return WidgetStatePropertyAll(Size(size, size));
  }

  @override
  WidgetStateProperty<MouseCursor?>? get mouseCursor {
    return WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return SystemMouseCursors.basic;
      }

      return SystemMouseCursors.click;
    });
  }

  @override
  WidgetStateProperty<Color?>? get overlayColor {
    return WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      return Colors.transparent;
    });
  }

  @override
  WidgetStateProperty<EdgeInsetsGeometry>? get padding {
    return WidgetStatePropertyAll(
      EdgeInsets.symmetric(
        horizontal: context.theme.spacingTheme.md,
        vertical: context.theme.spacingTheme.sm,
      ),
    );
  }

  @override
  WidgetStateProperty<Color>? get shadowColor {
    return WidgetStatePropertyAll(
      context.theme.colorScheme.onSurface.withValues(alpha: 0.4),
    );
  }

  @override
  WidgetStateProperty<OutlinedBorder>? get shape {
    return WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.theme.spacingTheme.sm),
      ),
    );
  }

  @override
  InteractiveInkFeatureFactory? get splashFactory {
    return context.theme.splashFactory;
  }

  @override
  WidgetStateProperty<Color>? get surfaceTintColor {
    return const WidgetStatePropertyAll(Colors.transparent);
  }

  @override
  MaterialTapTargetSize? get tapTargetSize {
    return context.theme.materialTapTargetSize;
  }

  @override
  WidgetStateProperty<TextStyle?> get textStyle {
    return WidgetStatePropertyAll(context.theme.textTheme.labelLarge);
  }

  @override
  VisualDensity? get visualDensity => VisualDensity.standard;

  //#endregion
}

class _PrimaryTabButtonStyle extends _ButtonStyle {
  //#region Initializer

  const _PrimaryTabButtonStyle(super.context);

  //#endregion

  //#region ButtonStyle

  @override
  WidgetStateProperty<Color?>? get backgroundColor {
    return WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      if (states.contains(WidgetState.selected)) {
        return context.theme.dsColorScheme.secondary.shade60;
      }

      return context.theme.colorScheme.surface;
    });
  }

  @override
  WidgetStateProperty<Color?>? get foregroundColor {
    return WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      if (states.contains(WidgetState.disabled)) {
        return context.theme.disabledColor;
      }

      if (states.contains(WidgetState.selected)) {
        return context.theme.colorScheme.onSecondary;
      }

      if (states.contains(WidgetState.hovered)) {
        return context.theme.dsColorScheme.tertiary.shade20;
      }

      return context.theme.dsColorScheme.secondaryTextColor;
    });
  }

  @override
  WidgetStateProperty<BorderSide?>? get side {
    return WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      if (states.contains(WidgetState.selected)) {
        return null;
      }

      return BorderSide(
        color: states.contains(WidgetState.hovered)
            ? context.theme.dsColorScheme.neutral.shade80
            : context.theme.dsColorScheme.neutral.shade90,
      );
    });
  }

  //#endregion
}

class _SecondaryTabButtonStyle extends _ButtonStyle {
  //#region Initializer

  const _SecondaryTabButtonStyle(super.context);

  //#endregion

  //#region ButtonStyle

  @override
  WidgetStateProperty<Color?>? get backgroundColor {
    return WidgetStatePropertyAll(context.theme.colorScheme.surface);
  }

  @override
  WidgetStateProperty<TextStyle?> get textStyle {
    return WidgetStateProperty.resolveWith<TextStyle?>((states) {
      return context.theme.textTheme.labelMedium?.copyWith(
        fontFamily: states.contains(WidgetState.selected)
            ? FontFamily.interSemiBold
            : null,
      );
    });
  }

  @override
  WidgetStateProperty<Color?>? get foregroundColor {
    return WidgetStateProperty.resolveWith((Set states) {
      if (states.contains(WidgetState.disabled)) {
        return context.theme.dsColorScheme.neutral.shade60;
      }

      if (states.contains(WidgetState.selected) ||
          states.contains(WidgetState.hovered)) {
        return context.theme.dsColorScheme.tertiary.shade20;
      }

      return context.theme.dsColorScheme.neutral.shade30;
    });
  }

  @override
  WidgetStateProperty<BorderSide?>? get side {
    return WidgetStateProperty.resolveWith((Set states) {
      return BorderSide(
        color: states.contains(WidgetState.disabled)
            ? context.theme.dsColorScheme.neutral.shade90
            : context.theme.dsColorScheme.neutral.shade80,
      );
    });
  }

  //#endregion
}

class _TabButtonBuilder extends StatefulWidget {
  //#region Initializer

  const _TabButtonBuilder({required this.onDispose, required this.builder});

  //#endregion

  //#region Properties

  final WidgetBuilder builder;
  final VoidCallback onDispose;

  //#endregion

  //#region Overriden methods

  @override
  State createState() => _TabButtonBuilderState();

  //#endregion
}

class _TabButtonBuilderState extends State<_TabButtonBuilder> {
  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return widget.builder(context);
  }

  @override
  void dispose() {
    widget.onDispose();

    super.dispose();
  }

  //#endregion
}
