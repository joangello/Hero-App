// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';

/// {@template ds_switch}
/// A Kounty design switch.
///
/// The switch itself does not maintain any state. Instead, when the
/// switch is toggled, the widget calls the [onChanged] callback. Most
/// widgets that use a switch will listen for the [onChanged] callback
/// and rebuild the switch with a new [value] to update the visual
/// appearance of the switch.
///
/// The following arguments are required:
///
/// * [value] determines whether the switch is on or off.
/// * [onChanged] is called when the user toggles the switch.
/// {@endtemplate}
class DSSwitch extends StatelessWidget {
  //#region Initializers

  /// {@macro ds_switch}
  const DSSwitch({
    required this.value,
    this.errorText,
    this.onChanged,
    this.title,
    super.key,
  });

  //#endregion

  /// An optional error to display below the [DSSwitch].
  final String? errorText;

  /// Called when the switch is toggled.
  final ValueChanged<bool>? onChanged;

  /// Optional title to display with the [DSSwitch].
  final String? title;

  /// Whether the switch is on or off.
  final bool value;

  //#region Computed Properties

  /// A boolean inidicating whether the [DSSwitch] is enabled or not.
  bool get isEnabled => onChanged != null;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged?.call(!value),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Switch(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                onChanged: onChanged,
                value: value,
              ),
              if (title != null && title!.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(
                    left: context.theme.spacingTheme.sm,
                    bottom: context.theme.spacingTheme.xs,
                  ),
                  child: Text(
                    title!,
                    style: context.theme.textTheme.labelLarge,
                  ),
                ),
            ],
          ),
          _buildError(context),
        ],
      ),
    );
  }

  //#endregion

  //#region Private methods

  Widget _buildError(BuildContext context) {
    if (isEnabled) {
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
