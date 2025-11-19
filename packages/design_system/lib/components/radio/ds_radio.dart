// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';

/// {@template ds_radio}
/// A design radio.
///
/// The radio button itself does not maintain any state. Instead, when the
/// radio button is selected, the widget calls the [onChanged] callback. Most
/// widgets that use a radio button will listen for the [onChanged] callback
/// and rebuild the radio button with a new [groupValue] to update the visual
/// appearance of the radio button.
///
/// The following arguments are required:
///
/// * [value] and [groupValue] together determine whether the radio button is
///   selected.
/// * [onChanged] is called when the user selects this radio button.
/// {@endtemplate}
class DSRadio<T> extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_radio}
  const DSRadio({
    required this.groupValue,
    required this.value,
    this.errorText,
    this.onChanged,
    this.title,
    super.key,
  });

  //#endregion

  //#region Properties

  /// An optional error to display below the [DSRadio].
  final String? errorText;

  /// The group value for the [DSRadio].
  final T groupValue;

  /// Called when one of the form fields changes.
  final ValueChanged<T?>? onChanged;

  /// Optional title to display in the [DSRadio].
  final String? title;

  /// The value associated to the [DSRadio].
  final T value;

  //#region Computed Properties

  /// A boolean indicating whether the [DSRadio] is enabled or not.
  bool get _isEnabled => onChanged != null;

  /// A boolean indicating whether the component should display the title text.
  bool get _hasTitle => title != null && title!.isNotEmpty;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return InkWell(
      focusColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: _hasTitle ? null : Colors.transparent,
      splashColor: _hasTitle ? null : Colors.transparent,
      onTap: () => onChanged?.call(value),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: context.theme.spacingTheme.xs,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: context.theme.spacingTheme.sm,
            children: [
              Radio(
                groupValue: groupValue,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onChanged: onChanged,
                overlayColor: _hasTitle ? WidgetStateColor.transparent : null,
                value: value,
                fillColor: _getFillColor(context),
                visualDensity: const VisualDensity(
                  horizontal: VisualDensity.minimumDensity,
                ),
              ),
              if (_hasTitle)
                Text(title!, style: context.theme.textTheme.labelLarge),
            ],
          ),
          if (_isEnabled && errorText != null) _buildError(context),
        ],
      ),
    );
  }

  //#endregion

  //#region Private methods

  Widget _buildError(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: context.theme.spacingTheme.xxs),
      child: Text(
        errorText!,
        textAlign: TextAlign.center,
        style: context.theme.textTheme.labelSmall?.copyWith(
          color: context.theme.colorScheme.error,
        ),
      ),
    );
  }

  WidgetStateProperty<Color?> _getFillColor(BuildContext context) {
    return WidgetStateProperty.all(
      errorText != null
          ? context.theme.radioTheme.fillColor?.resolve({WidgetState.error})
          : null,
    );
  }

  //#endregion
}
