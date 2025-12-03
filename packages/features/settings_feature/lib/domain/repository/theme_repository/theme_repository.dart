import 'dart:async';

import 'package:flutter/material.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

/// {@template theme_repository}
/// Default implementation of a theme persistence layer, backed by
/// [StreamingSharedPreferences].
///
/// This repository is responsible for:
/// - Reading the current [ThemeMode] from persistent storage.
/// - Persisting changes to the [ThemeMode].
/// - Exposing a reactive [Stream] of [ThemeMode] values so the UI
///   can rebuild automatically when the theme changes.
/// {@endtemplate}
class ThemeRepository {
  //#region Initializer

  /// {@macro theme_repository}
  ThemeRepository(StreamingSharedPreferences sharedPreferences)
    : _sharedPreferences = sharedPreferences;

  //#endregion

  /// Underlying reactive key–value storage used to persist the theme mode.
  final StreamingSharedPreferences _sharedPreferences;

  /// Storage key used to persist the theme mode value in
  /// [StreamingSharedPreferences].
  static const String _kThemeModeKey = 'com.hero.app_theme_mode';

  //#region Instance methods

  /// A stream that emits the current [ThemeMode] and any subsequent changes.
  ///
  /// This is useful for wiring the theme directly into the widget tree
  /// (e.g. in a `BlocBuilder` / `StreamBuilder`) so that whenever the
  /// persisted theme mode changes, the UI can rebuild with the new mode.
  Stream<ThemeMode> get stream {
    return _sharedPreferences
        .getInt(_kThemeModeKey, defaultValue: ThemeMode.system.index)
        .map((index) => ThemeMode.values[index]);
  }

  /// Returns the current [ThemeMode] as a one-shot value.
  ///
  /// Unlike [stream], this does not subscribe to future updates; it simply
  /// retrieves the latest stored theme index and maps it to a [ThemeMode].
  Future<ThemeMode> retrieve() async {
    final index = _sharedPreferences
        .getInt(_kThemeModeKey, defaultValue: ThemeMode.system.index)
        .getValue();

    return ThemeMode.values[index];
  }

  /// Persists the given [theme] as the current [ThemeMode].
  ///
  /// The mode is stored as its enum index under the [_kThemeModeKey].
  /// Once the value is written, any active listeners of [stream] will
  /// eventually receive the updated [ThemeMode].
  Future<void> update(ThemeMode theme) async {
    await _sharedPreferences.setInt(_kThemeModeKey, theme.index);
  }

  //#endregion
}
