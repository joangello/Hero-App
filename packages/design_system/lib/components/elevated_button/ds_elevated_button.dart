// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../button/ds_button.dart';

/// {@template ds_elevated_button}
/// A custom elevated button with additional customization options.
///
/// The [DSElevatedButton] extends [DSButton] and provides a reusable
/// elevated button with customizable content, style, and size. It also supports
/// optional leading and trailing widgets, making it versatile for
///  various UI needs.
///
/// Example:
/// ```dart
/// DSElevatedButton(
///   'Click Me'
///   onPressed: () {
///     print('Button pressed!');
///   },
///   leading: Icon(Icons.add),
///   trailing: Icon(Icons.arrow_forward),
///   size: ButtonSize.large,
/// );
/// ```
/// {@endtemplate}
final class DSElevatedButton extends DSButton {
  //#region Initializer

  /// {@macro ds_elevated_button}
  const DSElevatedButton(
    this.label, {
    this.leading,
    this.size = DSButtonSize.large,
    this.style = DSButtonStyle.primary,
    this.trailing,
    super.onPressed,
    super.key,
  });

  //#endregion

  /// A string that describes the purpose of the button.
  final String label;

  /// The widget to display before the button's content.
  final Widget? leading;

  /// The size of the button.
  final DSButtonSize size;

  /// A style that defines the design for the button.
  final DSButtonStyle style;

  /// The widget to display after the button's content.
  final Widget? trailing;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return _ElevatedButton(
      label,
      leading: leading,
      onPressed: onPressed,
      size: size,
      style: style,
      trailing: trailing,
    );
  }

  //#endregion
}

final class _ElevatedButton extends StatefulWidget {
  //#region Initializer

  const _ElevatedButton(
    this.label, {
    required this.size,
    required this.style,
    this.leading,
    this.trailing,
    this.onPressed,
  });

  //#endregion

  /// A string that describes the purpose of the button.
  final String label;

  /// The widget to display before the button's content.
  final Widget? leading;

  /// The callback function that is called when the button is pressed.
  final VoidCallback? onPressed;

  /// The size of the button.
  final DSButtonSize size;

  /// A style that defines the design for the button.
  final DSButtonStyle style;

  /// The widget to display after the button's content.
  final Widget? trailing;

  //#region Overriden methods

  @override
  State createState() => _ElevatedButtonState();

  //#endregion
}

final class _ElevatedButtonState extends State<_ElevatedButton> {
  //#region Initializer

  _ElevatedButtonState();

  //#endregion

  final _states = <WidgetState>{};

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final borderRadius = widget.size.borderRadius(context);
    final buttonSize = widget.size.getSize(context);
    final buttonStyle = widget.style.build(context);

    final isStrechSize = widget.size == DSButtonSize.strech;
    final states = widget.onPressed != null ? _states : [WidgetState.disabled];
    final iconColor = buttonStyle.foregroundColor?.resolve(states.toSet());

    return ElevatedButton(
      onPressed: widget.onPressed,
      onHover: _onHover,
      onFocusChange: _onFocusChange,
      style: buttonStyle.copyWith(
        minimumSize: WidgetStatePropertyAll(buttonSize),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        textStyle: WidgetStatePropertyAll(
          buttonStyle.textStyle
              ?.resolve(states.toSet())
              ?.copyWith(fontSize: widget.size.getFontSize(context)),
        ),
      ),
      child: Padding(
        padding: widget.size.padding(context),
        child: IntrinsicWidth(
          stepWidth: isStrechSize ? double.infinity : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLeading(iconColor),
              Text(widget.label),
              _buildTrailing(iconColor),
            ],
          ),
        ),
      ),
    );
  }

  //#endregion

  //#region Private methods

  Widget _buildLeading(Color? color) {
    if (widget.leading == null) return const SizedBox.shrink();

    final leadingWidget = Row(
      children: [
        widget.leading!,
        SizedBox(width: context.theme.spacingTheme.sm),
      ],
    );

    return color != null
        ? ColorFiltered(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            child: leadingWidget,
          )
        : leadingWidget;
  }

  Widget _buildTrailing(Color? color) {
    if (widget.trailing == null) return const SizedBox.shrink();

    final trailingWidget = Row(
      children: [
        SizedBox(width: context.theme.spacingTheme.sm),
        widget.trailing!,
      ],
    );

    return color != null
        ? ColorFiltered(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            child: trailingWidget,
          )
        : trailingWidget;
  }

  void _onFocusChange(bool isFocused) {
    setState(() {
      isFocused
          ? _states.add(WidgetState.selected)
          : _states.remove(WidgetState.selected);
    });
  }

  void _onHover(bool isHovered) {
    setState(() {
      isHovered
          ? _states.add(WidgetState.hovered)
          : _states.remove(WidgetState.hovered);
    });
  }

  //#endregion
}

extension _DSButtonSizeX on DSButtonSize {
  /// Returns the appropriate border radius based on the current
  /// [DSButtonSize].
  ///
  /// The method maps specific button sizes to corresponding values from the
  /// radiusTheme defined in the app's theme context.
  ///
  /// - [extraLarge], [large], and [strech] sizes use a medium radius.
  /// - [medium] and [small] sizes use a small radius.
  ///
  /// Example usage:
  /// ```dart
  /// final radius = DSButtonSize.large.borderRadius(context);
  /// ```
  double borderRadius(BuildContext context) {
    switch (this) {
      case DSButtonSize.extraLarge:
      case DSButtonSize.large:
      case DSButtonSize.strech:
        return context.theme.radiusTheme.md;

      case DSButtonSize.medium:
      case DSButtonSize.small:
        return context.theme.radiusTheme.sm;
    }
  }

  /// Returns the appropriate padding based on the current [DSButtonSize].
  ///
  /// Determines the padding by evaluating the current [DSButtonSize] and
  /// returning the corresponding padding from the theme's. It utilizes the
  /// context's theme to access the predefined size values.
  EdgeInsets padding(BuildContext context) {
    switch (this) {
      case DSButtonSize.extraLarge:
      case DSButtonSize.strech:
        return EdgeInsets.symmetric(
          horizontal: context.theme.spacingTheme.xlg,
          vertical: context.theme.spacingTheme.lg,
        );

      case DSButtonSize.large:
        return EdgeInsets.symmetric(
          horizontal: context.theme.spacingTheme.lg,
          vertical: context.theme.spacingTheme.md,
        );

      case DSButtonSize.medium:
        return EdgeInsets.symmetric(
          horizontal: context.theme.spacingTheme.md,
          vertical: context.theme.spacingTheme.sm,
        );

      case DSButtonSize.small:
        return EdgeInsets.symmetric(
          horizontal: context.theme.spacingTheme.md,
          vertical: context.theme.spacingTheme.sm,
        );
    }
  }
}
