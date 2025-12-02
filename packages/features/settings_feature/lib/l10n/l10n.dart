// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import 'settings_experience_localizations.dart';

/// An extension on [BuildContext] to provide simplified access to
/// authentication component localizations.
///
/// This extension adds a convenient [l10n] getter to [BuildContext], allowing
/// widgets to easily access the localized strings and resources defined in
/// [SettingsExperienceLocalizations]. By using this extension,
/// developers can access localization resources for the settings experience
/// without needing to manually retrieve the localization instance.
///
/// Usage example:
/// ```dart
/// Text(context.l10n.account);
/// ```
extension PetsExperienceLocalizationsX on BuildContext {
  /// Returns the current localization for the [BuildContext].
  ///
  /// This getter provides access to the [SettingsExperienceLocalizations]
  /// instance associated with the current context, enabling access to
  /// localized strings for pets-related UI components.
  SettingsExperienceLocalizations get l10n {
    return SettingsExperienceLocalizations.of(this);
  }
}
