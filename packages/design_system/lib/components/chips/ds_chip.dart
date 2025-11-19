// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';

/// An enumeration representing the available sizes for a Design System chip component.
///
/// [DSChipSize] provides three size options: large, medium, and small.
/// This enum is typically used to control the overall dimensions of chip
/// widgets within the design system, ensuring consistent sizing across
/// the application.
enum DSChipSize {
  /// Represents a large-sized chip.
  large,

  /// Represents a medium-sized chip.
  medium,

  /// Represents a small-sized chip.
  small,
}

/// An enumeration representing the appearance options for a Design System chip
/// component.
///
/// [DSChipAppearance] allows control over the chip's visual style,
/// providing options for a chip with or without a background. This enum helps
/// ensure consistency in chip appearance across the design system,
/// making it easy to distinguish between chips that should blend with the
/// background and those that should stand out.
enum DSChipAppearance {
  /// Represents a chip without background
  none,

  /// Represents a chip with background
  prominent,
}

/// An enumeration representing the border display options for a Design System chip
/// component.
///
/// [DSChipBorder] provides two options: none and visible. This enum
/// controls whether a border should be displayed around the chip, allowing
/// customization of the chip's visual style within the design system.
enum DSChipBorder {
  /// No border is displayed around the chip.
  none,

  /// A border is displayed around the chip.
  visible,
}

/// Extension on [DSChipSize] to provide additional functionality.
///
/// The [DSChipSizeX] extension adds utility methods to the
/// [DSChipSize] enum, allowing for convenient access to size-related
/// values like font size and padding.
extension DSChipSizeX on DSChipSize {
  /// Returns the size of the chip based on its [DSChipSize].
  double getSize(BuildContext context) {
    return switch (this) {
      DSChipSize.large => context.theme.sizeTheme.x(7.5),
      DSChipSize.medium => context.theme.sizeTheme.x(5.5),
      DSChipSize.small => context.theme.sizeTheme.xlg,
    };
  }

  /// Returns the padding for the chip based on its [DSChipSize].
  EdgeInsets padding(BuildContext context) {
    return switch (this) {
      DSChipSize.large => EdgeInsets.all(context.theme.spacingTheme.sm),
      DSChipSize.medium || DSChipSize.small => EdgeInsets.symmetric(
          horizontal: context.theme.spacingTheme.sm,
          vertical: context.theme.spacingTheme.xs,
        ),
    };
  }

  /// Returns the font size for the chip based on its [DSChipSize].
  double getFontSize(BuildContext context) {
    return switch (this) {
      DSChipSize.large || DSChipSize.medium => context.theme.sizeTheme.x(3.5),
      DSChipSize.small => context.theme.sizeTheme.md,
    };
  }
}

/// {@template chip_style}
/// Defines the style properties for a chip widget, including colors,
/// text style,
/// icon theme, and padding.
/// {@endtemplate}
class ChipStyle with Diagnosticable {
  /// {@macro chip_style}
  const ChipStyle({
    this.labelStyle,
    this.backgroundColor,
    this.iconTheme,
    this.borderColor,
    this.padding,
  });

  /// Background color of the chip.
  final Color? backgroundColor;

  /// Border color of the chip.
  final Color? borderColor;

  /// Text style for the label inside the chip.
  final TextStyle? labelStyle;

  /// Icon theme for icons within the chip.
  final IconThemeData? iconTheme;

  /// Internal padding for the chip content.
  final EdgeInsetsGeometry? padding;
}

/// {@template ds_chip_style}
/// An abstract class that defines the blueprint for custom chip styles in the
/// Kounty design system.
///
/// Classes that implement [DSChipStyle] are responsible for building and
/// returning a styled chip widget based on the provided configuration.
/// {@endtemplate}
abstract class DSChipStyle {
  /// {@macro ds_chip_style}
  const DSChipStyle({
    this.appearance = DSChipAppearance.prominent,
    this.border = DSChipBorder.visible,
  });

  //#region Properties

  /// A concrete implementation of the [DSChipStyle] for primary chip.
  factory DSChipStyle.primary({
    DSChipAppearance appearance = DSChipAppearance.prominent,
    DSChipBorder border = DSChipBorder.visible,
  }) {
    return PrimaryChipStyle(appearance: appearance, border: border);
  }

  /// A concrete implementation of the [DSChipStyle] for secondary chip.
  factory DSChipStyle.secondary({
    DSChipAppearance appearance = DSChipAppearance.prominent,
    DSChipBorder border = DSChipBorder.visible,
  }) {
    return SecondaryChipStyle(appearance: appearance, border: border);
  }

  /// A concrete implementation of the [DSChipStyle] for error chip.
  factory DSChipStyle.error({
    DSChipAppearance appearance = DSChipAppearance.prominent,
    DSChipBorder border = DSChipBorder.visible,
  }) {
    return ErrorChipStyle(appearance: appearance, border: border);
  }

  /// A concrete implementation of the [DSChipStyle] for tertiary chip.
  factory DSChipStyle.tertiary({
    DSChipAppearance appearance = DSChipAppearance.prominent,
    DSChipBorder border = DSChipBorder.visible,
  }) {
    return TertiaryChipStyle(appearance: appearance, border: border);
  }

  //#endregion

  /// The variable will tell us the appearance of the chip.
  final DSChipAppearance appearance;

  /// variable that shows not an edge on the chip
  final DSChipBorder border;

  //#region Instance methods

  /// Builds a [ChipStyle] with the given context.
  ChipStyle build(BuildContext context);

  //#endregion
}

/// {@template primary_chip_style}
/// A concrete implementation of the [DSChipStyle] for primary chips in the
/// Kounty design system.
///
/// Defines specific styles for primary chips, including background color,
/// label style, icon theme, and border color.
/// {@endtemplate}
final class PrimaryChipStyle extends DSChipStyle {
  //#region Initializer

  /// {@macro primary_chip_style}
  const PrimaryChipStyle({
    super.appearance = DSChipAppearance.prominent,
    super.border = DSChipBorder.visible,
  });

  //#endregion

  //#region KountyChipStyle

  @override
  ChipStyle build(BuildContext context) {
    return ChipStyle(
      padding: EdgeInsets.zero,
      backgroundColor: _buildAppeareance(context),
      labelStyle: context.theme.textTheme.bodyMedium?.copyWith(
        color: context.theme.dsColorScheme.primary.shade40,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: context.theme.iconTheme.copyWith(
        color: context.theme.dsColorScheme.primary.shade40,
      ),
      borderColor: _buildBorder(context),
    );
  }

  //#endregion

  //#region Private methods

  Color? _buildAppeareance(BuildContext context) {
    return switch (appearance) {
      DSChipAppearance.none => Colors.transparent,
      DSChipAppearance.prominent => context.theme.dsColorScheme.primary.shade95,
    };
  }

  Color? _buildBorder(BuildContext context) {
    return switch (border) {
      DSChipBorder.visible => context.theme.dsColorScheme.primary.shade90,
      DSChipBorder.none => Colors.transparent,
    };
  }

  //#endregion
}

/// {@template secondary_chip_style}
/// A concrete implementation of the [DSChipStyle] for secondary
/// chips in the
/// Kounty design system.
///
/// Defines specific styles for secondary chips, including background color,
/// label style, icon theme, and border color.
/// {@endtemplate}
final class SecondaryChipStyle extends DSChipStyle {
  //#region Initializer

  /// {@macro secondary_chip_style}
  const SecondaryChipStyle({
    super.appearance = DSChipAppearance.prominent,
    super.border = DSChipBorder.visible,
  });

  //#endregion

  //#region KountyChipStyle

  @override
  ChipStyle build(BuildContext context) {
    return ChipStyle(
      padding: EdgeInsets.zero,
      backgroundColor: _builAppeareance(context),
      borderColor: _buildBorder(context),
      iconTheme: context.theme.iconTheme.copyWith(
        color: context.theme.dsColorScheme.secondary.shade60,
      ),
      labelStyle: context.theme.textTheme.bodyMedium?.copyWith(
        color: context.theme.dsColorScheme.secondary.shade60,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  //#endregion

  //#region Private methods

  Color? _builAppeareance(BuildContext context) {
    return switch (appearance) {
      DSChipAppearance.none => Colors.transparent,
      DSChipAppearance.prominent =>
        context.theme.dsColorScheme.secondary.shade95,
    };
  }

  Color? _buildBorder(BuildContext context) {
    return switch (border) {
      DSChipBorder.visible => context.theme.dsColorScheme.secondary.shade90,
      DSChipBorder.none => Colors.transparent,
    };
  }

  //#endregion
}

/// {@template error_chip_style}
/// A concrete implementation of the [DSChipStyle] for error chips in the
/// Kounty design system.
///
/// Defines specific styles for error chips, including background color,
/// label style, icon theme, and border color.
/// {@endtemplate}
final class ErrorChipStyle extends DSChipStyle {
  //#region Initializer

  /// {@macro error_chip_style}
  const ErrorChipStyle({
    super.appearance = DSChipAppearance.prominent,
    super.border = DSChipBorder.visible,
  });

  //#endregion

  //#region KountyChipStyle

  @override
  ChipStyle build(BuildContext context) {
    return ChipStyle(
      padding: EdgeInsets.zero,
      backgroundColor: _buildAppeareance(context),
      labelStyle: context.theme.textTheme.bodyMedium?.copyWith(
        color: context.theme.dsColorScheme.error.shade60,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: context.theme.iconTheme.copyWith(
        color: context.theme.dsColorScheme.error.shade60,
      ),
      borderColor: _buildBorder(context),
    );
  }

  //#endregion

  //#region Private methods

  Color? _buildAppeareance(BuildContext context) {
    return switch (appearance) {
      DSChipAppearance.none => Colors.transparent,
      DSChipAppearance.prominent => context.theme.dsColorScheme.error.shade95,
    };
  }

  Color? _buildBorder(BuildContext context) {
    return switch (border) {
      DSChipBorder.visible => context.theme.dsColorScheme.error.shade90,
      DSChipBorder.none => Colors.transparent,
    };
  }

  //#endregion
}

/// {@template tertiary_chip_style}
/// A concrete implementation of the [DSChipStyle] for tertiary chips in the
/// Kounty design system.
///
/// Defines specific styles for tertiary chips, including background color,
/// label style, icon theme, and border color.
/// {@endtemplate}
final class TertiaryChipStyle extends DSChipStyle {
  //#region Initializer

  /// {@macro tertiary_chip_style}
  const TertiaryChipStyle({
    super.appearance = DSChipAppearance.prominent,
    super.border = DSChipBorder.visible,
  });

  //#endregion

  //#region KountyChipStyle

  @override
  ChipStyle build(BuildContext context) {
    return ChipStyle(
      padding: EdgeInsets.zero,
      backgroundColor: _buildAppeareance(context),
      labelStyle: context.theme.textTheme.bodyMedium?.copyWith(
        color: context.theme.dsColorScheme.tertiary.shade60,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: context.theme.iconTheme.copyWith(
        color: context.theme.dsColorScheme.tertiary.shade60,
      ),
      borderColor: _buildBorder(context),
    );
  }

  //#endregion

  //#region private methods

  Color? _buildAppeareance(BuildContext context) {
    return switch (appearance) {
      DSChipAppearance.none => Colors.transparent,
      DSChipAppearance.prominent =>
        context.theme.dsColorScheme.tertiary.shade95,
    };
  }

  Color? _buildBorder(BuildContext context) {
    return switch (border) {
      DSChipBorder.visible => context.theme.dsColorScheme.tertiary.shade90,
      DSChipBorder.none => Colors.transparent,
    };
  }

  //#endregion
}

/// {@template kounty_chip}
/// A custom chip widget that supports optional leading and trailing widgets,
/// customizable size, and different styles.
///
/// [KountyChip] can be used to display a styled label with optional icons,
/// making it suitable for use in various user interfaces.
/// {@endtemplate}
class KountyChip extends StatelessWidget {
  //#region Initializers

  /// {@macro kounty_chip}
  const KountyChip({
    required this.label,
    required this.size,
    this.leading,
    this.style,
    super.key,
  });

  //#endregion

  /// The main text label displayed on the chip.
  final Widget label;

  /// An optional widget displayed at the beginning of the chip.
  final Widget? leading;

  /// The size of the chip, which controls padding and font size.
  final DSChipSize size;

  /// The style of the chip, defining colors, border, and text style.
  final DSChipStyle? style;

  //#region Override methods

  @override
  Widget build(BuildContext context) {
    final chipStyle = (style ?? DSChipStyle.primary()).build(context);

    return Chip(
      avatar: leading,
      backgroundColor: chipStyle.backgroundColor,
      iconTheme: chipStyle.iconTheme,
      label: label,
      labelPadding: EdgeInsets.only(left: context.theme.spacingTheme.xs),
      padding: size.padding(context),
      side: BorderSide(color: chipStyle.borderColor ?? Colors.transparent),
      labelStyle: chipStyle.labelStyle?.copyWith(
        fontSize: size.getFontSize(context),
      ),
    );
  }

  //#endregion
}
