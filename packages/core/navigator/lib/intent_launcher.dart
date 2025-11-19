// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:async';

import 'package:flutter/material.dart';

import 'inherited_intent_launcher.dart';

/// A function signature for handling navigation-related intents.
typedef NavigationIntentHandler<T> =
    Future<dynamic> Function(BuildContext context, T intent);

/// {@template intent_not_registered_exception}
/// An exception that is thrown when a specific intent handler
/// is requested but hasn't been registered.
/// {@endtemplate}
class IntentNotRegisteredException implements Exception {
  /// {@macro intent_not_registered_exception}
  const IntentNotRegisteredException();
}

/// {@template navigation_intent}
/// The [NavigationIntent] abstract class serves as a fundamental building block
/// for structuring and managing navigation actions within the Flutter
/// application. It defines a blueprint for creating specific intent classes
/// that encapsulate navigation information, making it easier to handle and
/// route users to various screens or destinations based on their interactions.
/// {@endtemplate}
abstract class NavigationIntent {}

/// {@template intent_launcher}
/// The Flutter Intent Launcher is a powerful plugin that allows you to open
/// and interact with external features of the app. It provides a seamless way
/// to launch features from the Flutter app, enabling you to perform various
/// actions like starting surveys, etc.
/// {@endtemplate}
class IntentLauncher {
  final _intentHandlers = <Type, NavigationIntentHandler<NavigationIntent>>{};

  ///#region Instance methods

  /// A central mechanism for processing navigation intents and directing users
  /// to the appropriate screens or destinations within your app.
  @protected
  Future<T?> handleNavigationIntent<T>(
    BuildContext context,
    NavigationIntent navigationIntent,
  ) {
    final intentHandler = _intentHandlers[navigationIntent.runtimeType];

    if (intentHandler == null) throw const IntentNotRegisteredException();

    return intentHandler(context, navigationIntent) as Future<T?>;
  }

  /// Adds a new handler for the given navigation intent.
  void onNavigationIntent<T extends NavigationIntent>(
    NavigationIntentHandler<NavigationIntent> intentHandler,
  ) {
    _intentHandlers[T] = intentHandler;
  }

  ///#endregion

  ///#region Static methods

  /// Launches a [NavigationIntent] from the provided [BuildContext].
  ///
  /// This method searches the widget tree for an instance of
  /// [InheritedIntentLauncher] to access the application's [IntentLauncher].
  /// It then delegates the handling of the [navigationIntent] to the launcher
  /// instance.
  static Future<T?> launch<T>(
    BuildContext context,
    NavigationIntent navigationIntent,
  ) {
    final inherited = context
        .dependOnInheritedWidgetOfExactType<InheritedIntentLauncher>();

    assert(inherited != null, 'No IntentLauncher found in context');

    return inherited!.intentLauncher.handleNavigationIntent(
      context,
      navigationIntent,
    );
  }

  ///#endregion
}
