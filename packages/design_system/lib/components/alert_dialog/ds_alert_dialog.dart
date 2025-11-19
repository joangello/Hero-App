// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../../generated/fonts.gen.dart';

/// {@template ds_alert_dialog}
/// A custom alert dialog for displaying messages and actions.
///
/// [DSAlertDialog] is a highly customizable dialog widget designed to
/// display a title, message, optional content widgets, and action buttons. It
/// supports the inclusion of a primary button, a secondary button, and an
/// optional icon.
///
/// This dialog is styled to fit within the design system, including
/// theming, rounded corners, and spacing conventions.
/// {@endtemplate}
class DSAlertDialog extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_alert_dialog}
  const DSAlertDialog(
    this.title, {
    this.actions,
    this.content,
    this.message,
    super.key,
  });

  //#endregion

  //#region Properties

  /// The (optional) set of actions that are displayed at the bottom of the
  /// dialog with an [OverflowBar].
  final List<Widget>? actions;

  /// The widget below this widget in the tree.
  final Widget? content;

  /// The main text content of the dialog.
  final String? message;

  /// The title of the dialog.
  final String title;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(context.theme.radiusTheme.lg),
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(context.theme.spacingTheme.lg),
        width: context.theme.sizeTheme.x(78),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: context.theme.textTheme.titleLarge?.copyWith(
                color: context.theme.dsColorScheme.primaryTextColor,
                fontFamily: FontFamily.interSemiBold,
              ),
            ),
            if (message != null && message!.isNotEmpty) ...[
              SizedBox(height: context.theme.spacingTheme.sm),
              Text(
                message!,
                style: context.theme.textTheme.bodySmall?.copyWith(
                  color: context.theme.dsColorScheme.neutral.shade30,
                ),
              ),
            ],
            if (content != null) ...[
              SizedBox(height: context.theme.spacingTheme.xxlg),
              content!,
            ],
            if (actions != null && actions!.isNotEmpty)
              _Footer(actions: actions!),
          ],
        ),
      ),
    );
  }

  //#endregion
}

class _Footer extends StatelessWidget {
  //#region Initializer

  const _Footer({required this.actions});

  //#endregion

  //#region Properties

  final List<Widget> actions;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: context.theme.spacingTheme.xlg),
        if (actions.length < 3)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: context.theme.spacingTheme.md,
            children: actions,
          )
        else
          Center(
            child: Column(
              spacing: context.theme.spacingTheme.md,
              children: actions,
            ),
          ),
      ],
    );
  }

  //#endregion
}
