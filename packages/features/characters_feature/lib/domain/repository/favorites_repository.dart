import 'dart:async';
import 'dart:developer';

import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

/// {@template favorites_repository}
/// A simple local repository responsible for managing favorite character IDs.
///
/// This repository stores the IDs of favorite characters in
/// [SharedPreferences] and exposes a reactive [Stream] so that the UI
/// (or any consumer) can listen for changes in real time.
///
/// Favorites are persisted as a `StringList` under the key
/// [_favoritesKey], and mirrored in memory through a [BehaviorSubject]
/// to provide the latest value to new subscribers.
/// {@endtemplate}
class FavoritesRepository {
  //#region Initializer

  /// {@macro favorites_repository}
  ///
  /// The [sharedPreferences] instance is used as the underlying storage
  /// mechanism for persisting the set of favorite character IDs.
  FavoritesRepository(StreamingSharedPreferences sharedPreferences)
    : _sharedPreferences = sharedPreferences {
    _preference = _sharedPreferences.getStringList(
      _favoritesKey,
      defaultValue: const <String>[],
    );
  }

  //#endregion

  //#region Private properties

  /// Underlying key–value storage used to persist favorites between app runs.
  final StreamingSharedPreferences _sharedPreferences;

  //#endregion

  late final Preference<List<String>> _preference;

  //#region Private static properties

  /// Key used to store the list of favorite character IDs in
  /// [SharedPreferences].
  static const _favoritesKey = 'com.hero.favorites_characters';

  //#endregion

  //#region Instance methods

  /// A stream that emits the current set of favorite character IDs
  /// and any subsequent updates.
  ///
  /// Consumers can subscribe to this stream to react to favorite changes
  /// in real time (e.g. updating UI badges, lists, etc.).
  Stream<List<String>> get favoriteIdsStream => _sharedPreferences
      .getStringList(_favoritesKey, defaultValue: [])
      .asBroadcastStream();

  /// Returns the current set of favorite character IDs as a one-shot value.
  ///
  /// Unlike [favoriteIdsStream], this does not subscribe to future updates.
  List<String> getFavoriteIds() {
    return _sharedPreferences
        .getStringList(_favoritesKey, defaultValue: [])
        .getValue();
  }

  /// Toggles the favorite status of the character with the given [characterId].
  ///
  /// - If the ID is already in the favorites set, it will be removed.
  /// - If the ID is not present, it will be added.
  ///
  /// After updating the in-memory set, the new value is persisted to
  /// [SharedPreferences] and emitted through [favoriteIdsStream].
  ///
  /// Any error that occurs during persistence is logged via [log].
  Future<void> toggleFavorite(String characterId) async {
    try {
      final current = _preference.getValue();
      final updated = List<String>.from(current);

      if (updated.contains(characterId)) {
        updated.remove(characterId);
      } else {
        updated.add(characterId);
      }

      await _sharedPreferences.setStringList(_favoritesKey, updated);
    } catch (error) {
      log(error.toString());
    }
  }

  //#endregion
}
