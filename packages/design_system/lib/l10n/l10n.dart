// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import 'design_system_localizations.dart';

/// An extension on [BuildContext] to provide easy access to localization
/// resources.
///
/// This extension allows any widget with access to `BuildContext` to quickly
/// retrieve the current [DesignSystemLocalizations] instance. This
/// simplifies accessing localized strings within the application by exposing a
/// convenient [l10n] getter.
///
/// Usage example:
/// ```dart
/// Text(context.l10n.signInButtonLabel);
/// ```
extension DesignSystemLocalizationsX on BuildContext {
  /// Returns the current localization for the `BuildContext`.
  ///
  /// This getter provides access to the localized strings and resources
  /// defined  in [DesignSystemLocalizations] for the current
  /// context. It retrieves the localization instance using
  /// [DesignSystemLocalizations.of], making it easy to access
  /// localized content within widgets.
  DesignSystemLocalizations get l10n {
    return DesignSystemLocalizations.of(this);
  }
}
