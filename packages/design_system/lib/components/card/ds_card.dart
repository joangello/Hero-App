// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';

/// {@template ds_card}
/// A Design card: a panel with slightly rounded corners and an
/// elevation shadow.
///
/// [DSCard] provides a convenient way to wrap content in a container
/// with a styled background, rounded corners, and a subtle shadow effect.
/// This widget is highly customizable through the theme provided in the
/// context.
/// {@endtemplate}
class DSCard extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_card}
  const DSCard({
    required this.child,
    this.contentPadding,
    this.elevation = 1,
    super.key,
  });

  //#endregion

  //#region Properties

  /// The widget below this widget in the tree.
  final Widget child;

  /// Empty space to inscribe inside the child content. The [child], is
  /// placed inside this padding.
  final EdgeInsetsGeometry? contentPadding;

  /// The elevation level of the card.
  ///
  /// This determines the intensity of the shadow effect.
  /// The default value is 1.
  /// Higher values result in more pronounced shadows.
  final int elevation;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      padding: contentPadding ?? EdgeInsets.all(context.theme.spacingTheme.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.theme.radiusTheme.md),
        boxShadow: _getBoxShadows(context),
        color: context.theme.colorScheme.surface,
        border: Border.all(
          color: context.theme.dsColorScheme.neutral.shade90,
        ),
      ),
      child: child,
    );
  }

  //#endregion

  //#region Private methods

  List<BoxShadow> _getBoxShadows(BuildContext context) {
    if (elevation <= 0) return [];

    final color = context.theme.colorScheme.onSurface.withValues(
      alpha: 0.04,
    );

    return [
      BoxShadow(
        blurRadius: context.theme.radiusTheme.xs * elevation,
        color: color.withValues(alpha: 0.06 * elevation),
        offset: Offset(0, context.theme.spacingTheme.xs * elevation),
      ),
      BoxShadow(
        blurRadius: context.theme.radiusTheme.xxs * (elevation - 0.5),
        color: color.withValues(alpha: 0.04 * elevation),
      ),
    ];
  }

  //#endregion
}
