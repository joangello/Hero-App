// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

/// {@template storage_exception}
/// Exception thrown if a storage operation fails.
/// {@endtemplate}
class StorageException implements Exception {
  //#region Initializer

  /// {@macro storage_exception}
  const StorageException(this.error, [this.stackTrace]);

  /// Error thrown during the storage operation.
  final Object error;

  /// Optional stack trace for the exception.
  final StackTrace? stackTrace;

  //#endregion
}

/// A Dart Storage Client Interface
abstract class Storage {
  /// Removes all key, value pairs asynchronously.
  /// * Throws a [StorageException] if the delete fails.
  Future<void> clear();

  /// Removes the value for the provided [key] asynchronously.
  /// * Return a boolean indicating whether the value associated
  /// to the key was deleted.
  Future<bool> delete({required String key});

  /// Returns value for the provided [key].
  /// Read returns `null` if no value is found for the given [key].
  /// * Throws a [StorageException] if the read fails.
  Future<String?> read({required String key});

  /// Writes the provided [key], [value] pair asynchronously.
  /// * Throws a [StorageException] if the write fails.
  Future<void> write({required String key, required String value});
}
