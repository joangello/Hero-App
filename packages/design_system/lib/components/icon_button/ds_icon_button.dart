// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../button/ds_button.dart';

/// {@template ds_icon_button}
/// A custom icon button with additional customization options.
///
/// The [DSIconButton] extends [DSButton] and provides a reusable
/// icon button with customizable content and style making it versatile for
/// various UI needs.
///
/// Example:
/// ```dart
/// DSIconButton(
///   Icon(Icons.abc)
///   onPressed: () {
///     print('Button pressed!');
///   },
/// );
/// ```
/// {@endtemplate}
final class DSIconButton extends DSButton {
  //#region Initializer

  /// {@macro ds_icon_button}
  const DSIconButton({
    required this.icon,
    required this.onPressed,
    this.style = DSButtonStyle.primary,
    super.key,
  });

  //#endregion

  /// The icon to display inside the button.
  final Widget icon;

  /// The callback that is called when the button is tapped or otherwise activated.
  final VoidCallback? onPressed;

  /// The style of the button.
  final DSButtonStyle style;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final buttonStyle = style.build(context);
    const shape = WidgetStatePropertyAll(CircleBorder());

    return IconButton(
      icon: Padding(
        padding: EdgeInsets.all(context.theme.spacingTheme.sm),
        child: icon,
      ),
      style: buttonStyle.copyWith(shape: shape),
      onPressed: onPressed,
    );
  }

  //#endregion
}
