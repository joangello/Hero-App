// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import 'intent_launcher.dart';

/// {@template inherited_intent_launcher}
/// A widget that simplifies the integration of intent launching functionality
/// throughout the Flutter app. It acts as an inherited widget, making it easy
/// to access an `IntentLauncher` instance from any part of your widget tree.
/// This simplifies the process of launching intents, such as opening features
/// without the need to pass the `IntentLauncher` instance explicitly.
/// {@endtemplate}
class InheritedIntentLauncher extends InheritedWidget {
  ///#region Initializer

  /// {@macro inherited_intent_launcher}
  const InheritedIntentLauncher({
    required this.intentLauncher,
    required super.child,
    super.key,
  });

  ///#endregion

  ///#region Properties

  /// A launcher that allows you to open and interact with external features of
  /// the app.
  final IntentLauncher intentLauncher;

  //#endregion

  ///#region Overriden methods

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }

  ///#endregion

  ///#region Static methods

  /// The state from the closest instance of this class that encloses the given
  /// context.
  ///
  /// Typical usage is as follows:
  ///
  /// ```dart
  /// InheritedIntentLauncher.of(context)
  /// ```
  ///
  /// If there is no [InheritedIntentLauncher] in the give [context], this
  /// function will throw an assert.
  ///
  /// This method can be expensive (it walks the element tree).
  static InheritedIntentLauncher of(BuildContext context) {
    final result = context
        .dependOnInheritedWidgetOfExactType<InheritedIntentLauncher>();

    assert(result != null, 'No InheritedIntentLauncher found in context');

    return result!;
  }

  ///#endregion
}
