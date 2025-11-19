// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../intent_launcher.dart';

/// An extension on [BuildContext] that provides a convenient method to launch
/// navigation intents within the widget tree.
///
/// This extension enables any widget with access to [BuildContext] to invoke
/// a navigation action by simply calling `.launch()` with a [NavigationIntent].
///
/// It delegates the actual intent handling to the [IntentLauncher] class,
/// ensuring that the launching mechanism is centralized and consistent across
/// the app.
extension ContextIntentLauncher on BuildContext {
  /// Launches the given [intent] from the current [BuildContext].
  ///
  /// Returns a [Future] that completes with a result of type [T], if any.
  /// Delegates to [IntentLauncher.launch] to handle the underlying logic.
  Future<T?> launch<T>(NavigationIntent intent) {
    return IntentLauncher.launch(this, intent);
  }
}
