// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../extensions/extensions.dart';

/// {@template ds_svg_icon_data}
/// A data object representing the path to an SVG asset and its associated
/// package (if any). This is used as the data structure for building
/// custom SVG icons in the [DSSvgIcon] widget.
///
/// You can use this to encapsulate the reference to an asset icon in a way
/// similar to how [IconData] works with `Icon`.
/// {@endtemplate}
class DSSvgIconData {
  //#region Initializer

  /// {@macro ds_svg_icon_data}
  const DSSvgIconData(this.assetName, {this.package});

  //#endregion

  /// The asset path for the SVG icon.
  final String assetName;

  /// The optional package that contains the SVG asset.
  final String? package;
}

/// {@template ds_svg_icon}
/// A custom widget that displays an SVG icon using the provided
/// [DSSvgIconData]. It mimics the behavior of Flutter's [Icon] widget
/// but supports vector-based SVG assets.
///
/// This widget respects the [IconTheme] defined in the context, allowing
/// for consistent sizing and coloring across the UI. It also supports
/// optional overrides for [color] and [size].
///
/// Example usage:
///
/// ```dart
/// DSSvgIcon(
///   DSSvgIconData('assets/icons/chart.svg'),
///   color: Colors.blue,
///   size: 24,
/// )
/// ```
/// {@endtemplate}
final class DSSvgIcon extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_svg_icon}
  const DSSvgIcon(
    this.iconData, {
    this.backgroundColor,
    this.borderRadius,
    this.color,
    this.elevation = 0,
    this.size,
    super.key,
  });

  //#endregion

  /// The background color for the widget.
  final Color? backgroundColor;

  /// The radius value on the horizontal and vertical axis.
  final double? borderRadius;

  /// The color to apply to the icon. If null, falls back to the current
  /// [IconTheme] color.
  final Color? color;

  /// The SVG icon data that describes the asset location and package.
  final DSSvgIconData iconData;

  /// The elevation level of the card.
  ///
  /// This determines the intensity of the shadow effect.
  /// The default value is 1.
  /// Higher values result in more pronounced shadows.
  final int elevation;

  /// The size of the icon. If null, falls back to [IconTheme] size.
  final double? size;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final iconTheme = context.theme.iconTheme;
    final effectiveColor = color ?? iconTheme.color;

    return Container(
      decoration: BoxDecoration(
        boxShadow: _getBoxShadows(context),
        color: backgroundColor,
        borderRadius: backgroundColor != null
            ? BorderRadius.circular(
                borderRadius ?? context.theme.radiusTheme.sm,
              )
            : null,
      ),
      padding: backgroundColor != null
          ? EdgeInsets.all(context.theme.spacingTheme.sm)
          : null,
      child: SvgPicture.asset(
        iconData.assetName,
        width: size ?? iconTheme.size,
        height: size ?? iconTheme.size,
        package: iconData.package ?? 'design_system',
        colorFilter: effectiveColor != null
            ? ColorFilter.mode(effectiveColor, BlendMode.srcIn)
            : null,
      ),
    );
  }

  //#endregion

  //#region Private methods

  List<BoxShadow> _getBoxShadows(BuildContext context) {
    if (elevation <= 0) return [];

    final baseColor = context.theme.colorScheme.onSurface.withValues(
      alpha: 0.04,
    );
    final baseBlur = context.theme.radiusTheme.xxs;
    final baseOffset = context.theme.spacingTheme.xs;

    return [
      BoxShadow(
        blurRadius: baseBlur * elevation,
        color: baseColor.withValues(alpha: 0.06 * elevation),
        offset: Offset(0, baseOffset * elevation),
      ),
      BoxShadow(
        blurRadius: baseBlur * (elevation - 0.5),
        color: baseColor.withValues(alpha: 0.04 * elevation),
      ),
    ];
  }

  //#endregion
}
