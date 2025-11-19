// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'storage.dart';

/// {@template secure_storage}
/// A Secure Storage client which implements the base [Storage] interface.
/// [SecureStorage] uses `FlutterSecureStorage` internally.
///
/// ```dart
/// // Create a `SecureStorage` instance.
/// final storage = const SecureStorage();
///
/// // Write a key/value pair.
/// await storage.write(key: 'my_key', value: 'my_value');
///
/// // Read value for key.
/// final value = await storage.read(key: 'my_key'); // 'my_value'
/// ```
/// {@endtemplate}
class SecureStorage implements Storage {
  //#region Initializers

  /// {@macro secure_storage}
  const SecureStorage([FlutterSecureStorage? secureStorage])
    : _secureStorage =
          secureStorage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock,
            ),
          );
  final FlutterSecureStorage _secureStorage;
  //#endregion

  //#region Storage

  /// Removes all key, value pairs asynchronously.
  ///
  /// * Throws a [StorageException] if the delete fails.
  @override
  Future<void> clear() async {
    try {
      await _secureStorage.deleteAll();
    } on Exception catch (error, stackTrace) {
      throw StorageException(error, stackTrace);
    }
  }

  /// Removes the value for the provided [key] asynchronously.
  /// * Return a boolean indicating whether the value associated
  /// to the key was deleted.
  @override
  Future<bool> delete({required String key}) async {
    try {
      await _secureStorage.delete(key: key);
      return true;
    } catch (error) {
      log('failed to delete the value associated to the key $key error $error');
      return false;
    }
  }

  /// Returns value for the provided [key].
  /// Read returns `null` if no value is found for the given [key].
  /// * Throws a [StorageException] if the read fails.
  @override
  Future<String?> read({required String key}) async {
    try {
      return await _secureStorage.read(key: key);
    } on Exception catch (error, stackTrace) {
      throw StorageException(error, stackTrace);
    }
  }

  /// Writes the provided [key], [value] pair asynchronously.
  ///
  /// * Throws a [StorageException] if the write fails.
  @override
  Future<void> write({required String key, required String value}) async {
    try {
      await _secureStorage.write(key: key, value: value);
    } on Exception catch (error, stackTrace) {
      throw StorageException(error, stackTrace);
    }
  }
}
