// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../list_item/ds_list_item.dart';
import '../radio/ds_radio.dart';

/// {@template ds_item_selection}
/// A single fixed-height row that allows selection and typically contains some
/// text as well as a leading icon.
/// {@endtemplate}
class DSItemSelection<T> extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_item_selection}
  const DSItemSelection({
    required this.groupValue,
    required this.title,
    required this.value,
    this.contentPadding,
    this.leading,
    this.onChanged,
    this.subtitle,
    super.key,
  });

  //#endregion

  /// Empty space to inscribe inside the child content
  final EdgeInsetsGeometry? contentPadding;

  /// The group value for the [DSItemSelection].
  final T groupValue;

  /// A widget to display before the title.
  ///
  /// Typically an [Icon] widget.
  final Widget? leading;

  /// Called when one of the form fields changes.
  final ValueChanged<T?>? onChanged;

  /// The primary content of the [DSItemSelection].
  final String title;

  /// The secondary content of the [DSItemSelection].
  final String? subtitle;

  /// The value associated to the [DSItemSelection].
  final T value;

  //#region Computed Properties

  bool get _isEnabled => onChanged != null;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return DSListItem(
      contentPadding: contentPadding,
      leading: leading,
      onTap: () => onChanged?.call(value),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.theme.spacingTheme.xs,
        children: [
          Text(
            title,
            style: context.theme.listTileTheme.titleTextStyle?.copyWith(
              color: _isEnabled ? context.theme.disabledColor : null,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: context.theme.listTileTheme.subtitleTextStyle?.copyWith(
                color: _isEnabled
                    ? context.theme.dsColorScheme.secondaryTextColor
                    : null,
              ),
            ),
        ],
      ),
      trailing: DSRadio(
        groupValue: groupValue,
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  //#endregion
}
