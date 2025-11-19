// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'navigator.dart';

/// {@template intent_collection}
/// An abstract class that serves as a blueprint for managing a collection
/// of navigation intents within the Flutter application.
///
/// Implementers of this class are responsible for registering specific
/// intents to the [IntentLauncher], enabling navigation actions to be
/// triggered based on user interaction or other events.
///
/// Implementations of [register] should handle the registration of any
/// necessary intents for navigation actions within the app.
/// {@endtemplate}
// ignore: one_member_abstracts
abstract class IntentCollection {
  /// Registers the navigation intents with the [IntentLauncher].
  ///
  /// This method allows for managing navigation intents by providing
  /// an instance of [IntentLauncher] that can register various intents
  /// to be executed based on the specific context of the app.
  void register(IntentLauncher intentLauncher);
}
