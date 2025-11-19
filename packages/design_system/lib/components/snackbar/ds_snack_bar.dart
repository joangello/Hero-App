// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../button/ds_button.dart';

/// {@template ds_snack_bar}
/// A customizable snackbar component for displaying messages and actions.
///
/// [DSSnackBar] is a flexible and reusable widget that allows you to
/// display brief messages or notifications to users. It supports optional
/// leading icons, actions (e.g., buttons), and configurable display durations.
/// The snackbar can also include a close icon for user-dismissable
/// notifications.
///
/// The [message] property is required to display the primary content, and
/// optional properties such as [leading], [action], and [showCloseIcon] can
/// enhance the snackbar's functionality and appearance.
/// {@endtemplate}
class DSSnackBar extends StatelessWidget {
  //#region Initializers

  /// {@macro ds_snack_bar}
  const DSSnackBar({
    required this.message,
    this.action,
    this.duration = const Duration(milliseconds: 4000),
    this.leading,
    this.showCloseIcon = false,
    super.key,
  });

  //#endregion

  //#region Properties

  /// Action that will only receive a button type widget.
  final DSButton? action;

  /// Duration of the snack bar
  final Duration duration;

  /// A widget located to the left of the snackbar.
  final Widget? leading;

  /// The message content.
  final String message;

  /// Whether or not to display the button to close the snackbat
  final bool showCloseIcon;

  //#endregion

  //#region Consts

  static const int maxNumberOfCharactersPerLine = 50;
  static const int minNumberForLongAction = 10;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(minWidth: 600, maxWidth: 688),
        padding: EdgeInsets.all(context.theme.spacingTheme.sm),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.theme.radiusTheme.sm),
          color: context.theme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              blurRadius: context.theme.radiusTheme.xs,
              offset: Offset(0, context.theme.spacingTheme.xs),
              color: context.theme.colorScheme.onSurface.withValues(
                alpha: 0.06,
              ),
            ),
            BoxShadow(
              blurRadius: context.theme.radiusTheme.xxs,
              color: context.theme.colorScheme.onSurface.withValues(
                alpha: 0.04,
              ),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[
              leading!,
              SizedBox(width: context.theme.spacingTheme.sm),
            ],
            Text(
              message,
              style: context.theme.textTheme.labelMedium?.copyWith(
                color: context.theme.dsColorScheme.error,
              ),
            ),
            if (action != null) action!,
          ],
        ),
      ),
    );
  }

  //#endregion

  //#region Instance methods

  /// Shows a [DSSnackBar] across all registered [Scaffold]s.
  void show(BuildContext context) {
    late final OverlayEntry entry;
    const animationDuration = Duration(milliseconds: 300);
    final overlay = Overlay.of(context, rootOverlay: true);
    final controller = AnimationController(
      vsync: Navigator.of(context),
      duration: animationDuration,
    );

    entry = OverlayEntry(
      builder: (context) {
        return Positioned(
          bottom: context.theme.spacingTheme.xxlg,
          left: context.theme.spacingTheme.xxlg,
          right: context.theme.spacingTheme.xxlg,
          child: SafeArea(child: _buildAnimatedBuilder(controller)),
        );
      },
    );

    overlay.insert(entry);
    controller.forward();

    Future.delayed(duration, () async {
      await controller.reverse();
      entry.remove();
    });
  }

  //#endregion

  //#region Private methods

  Widget _buildAnimatedBuilder(AnimationController controller) {
    final slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

    final fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return SlideTransition(
          position: slideAnimation,
          child: FadeTransition(opacity: fadeAnimation, child: child),
        );
      },
      child: this,
    );
  }

  //#endregion
}
