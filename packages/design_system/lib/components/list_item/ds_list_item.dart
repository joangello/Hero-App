// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../card/ds_card.dart';

/// {@template ds_list_item}
// A reusable list item component that displays leading, content, and trailing
// widgets.
///
/// The [DSListItem] is a customizable widget typically used inside lists or
/// settings views. It supports:
///
/// - A leading widget (usually an icon or image).
/// - A main content widget that expands to fill available space.
/// - A trailing widget (e.g. icon, text, or action).
/// - A tappable interaction via [onTap].
/// - Optional padding via [contentPadding].
/// {@endtemplate}
class DSListItem extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_list_item}
  const DSListItem({
    required this.content,
    this.contentPadding,
    this.horizontalTitleGap,
    this.leading,
    this.onTap,
    this.trailing,
    super.key,
  });

  //#endregion

  /// The primary content of the [DSListItem].
  final Widget content;

  /// Empty space to inscribe inside the child content
  final EdgeInsetsGeometry? contentPadding;

  /// The horizontal gap between the titles and the leading/trailing widgets.
  final double? horizontalTitleGap;

  /// A widget to display before the content.
  ///
  /// Typically an [Icon] widget.
  final Widget? leading;

  /// Called when the item is pressed.
  final VoidCallback? onTap;

  /// A widget to display after the content.
  ///
  /// Typically an [Icon] widget.
  final Widget? trailing;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return DSCard(
      contentPadding: EdgeInsets.zero,
      child: Material(
        child: InkWell(
          onTap: () => onTap?.call(),
          child: Padding(
            padding: contentPadding ??
                EdgeInsets.all(
                  context.theme.spacingTheme.lg,
                ),
            child: Row(
              spacing: horizontalTitleGap ?? context.theme.spacingTheme.sm,
              children: [
                if (leading != null) leading!,
                Expanded(child: content),
                if (trailing != null) ...[const Spacer(), trailing!],
              ],
            ),
          ),
        ),
      ),
    );
  }

  //#endregion
}
