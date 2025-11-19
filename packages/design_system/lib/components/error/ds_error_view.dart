// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../../generated/fonts.gen.dart';
import '../../images/kounty_images.dart';
import '../../l10n/l10n.dart';
import '../button/ds_button.dart';
import '../elevated_button/ds_elevated_button.dart';

/// {@template ds_error_view}
/// A reusable widget that displays a standard error message with a retry
/// button.
///
/// This view is typically used when a data request fails, providing users with
/// feedback and a way to retry the operation.
///
/// It displays an image, a primary error message, a short description, and
/// a secondary-styled retry button. The visuals follow the design system.
/// {@endtemplate}
class DSErrorView extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_error_view}
  const DSErrorView({required this.onRetry, super.key});

  //#endregion

  //#region Properties

  /// The callback that is triggered when the user presses the retry button.
  final VoidCallback onRetry;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: context.theme.spacingTheme.lg,
      children: [
        KountyImages.alert,
        Text(
          context.l10n.somethingWentWrong,
          style: context.theme.textTheme.titleMedium?.copyWith(
            color: context.theme.dsColorScheme.primaryTextColor,
            fontFamily: FontFamily.interSemiBold,
          ),
        ),
        Text(
          context.l10n.looksLikeThereWasAnIssue,
          style: context.theme.textTheme.bodySmall,
        ),
        DSElevatedButton(
          context.l10n.retry,
          onPressed: onRetry,
          style: DSButtonStyle.secondary,
        ),
      ],
    );
  }

  //#endregion
}
