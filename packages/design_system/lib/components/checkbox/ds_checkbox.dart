// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';

/// {@template ds_checkbox}
/// A Design System checkbox.
///
/// When the state of the checkbox changes, the widget calls
/// the [onChanged] callback. Most widgets that use a checkbox will
/// listen for the [onChanged] callback and rebuild the checkbox with a
/// new [value] to update the visual appearance of the checkbox.
/// {@endtemplate}
class DSCheckbox extends StatelessWidget {
  //#region Initializers

  /// {@macro ds_checkbox}
  const DSCheckbox({
    required this.value,
    this.autovalidateMode,
    this.errorText,
    this.onChanged,
    this.side,
    this.title,
    this.titleTextStyle,
    this.tristate = false,
    super.key,
  });

  //#endregion

  /// Used to enable/disable this form field auto validation and update its
  /// error text.
  final AutovalidateMode? autovalidateMode;

  /// An optional error to display below the [DSCheckbox].
  final String? errorText;

  /// Called when one of the form fields changes.
  final ValueChanged<bool?>? onChanged;

  /// The color and width of the checkbox's border.
  final BorderSide? side;

  /// Optional title to display in the [DSCheckbox].
  final String? title;

  /// The text style for Checkbox [title].
  final TextStyle? titleTextStyle;

  /// If true the checkbox's [value] can be true, false, or null.
  ///
  /// Checkbox displays a dash when its value is null.
  final bool tristate;

  /// The value associated to the [DSCheckbox].
  final bool? value;

  //#region Computed Properties

  /// Whether this [DSCheckbox] is enabled or not.
  bool get isEnabled => onChanged != null;

  /// Whether this [DSCheckbox] is has an error.
  bool get hasError => errorText != null;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => onChanged?.call(value),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                isError: hasError,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onChanged: onChanged,
                side: side,
                tristate: tristate,
                value: value,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    context.theme.radiusTheme.xs,
                  ),
                ),
              ),
              if (title != null && title!.isNotEmpty)
                Text(
                  title!,
                  style: titleTextStyle ?? context.theme.textTheme.labelSmall,
                ),
            ],
          ),
        ),
        _buildError(context),
      ],
    );
  }

  //#endregion

  //#region Private methods

  Widget _buildError(BuildContext context) {
    if (isEnabled && (hasError && errorText!.isNotEmpty)) {
      return Padding(
        padding: EdgeInsets.only(left: context.theme.spacingTheme.md),
        child: Text(
          errorText!,
          textAlign: TextAlign.center,
          style: context.theme.textTheme.labelSmall?.copyWith(
            color: context.theme.colorScheme.error,
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  //#endregion
}
