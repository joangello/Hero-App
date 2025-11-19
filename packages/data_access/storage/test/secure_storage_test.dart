// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:storage/storage.dart.dart';

import 'secure_storage_test.mocks.dart';

@GenerateMocks([FlutterSecureStorage])
void main() {
  group('SecureStorageTests', () {
    late MockFlutterSecureStorage storage;

    setUp(() {
      storage = MockFlutterSecureStorage();
    });

    test('Should be initialized', () {
      // Given, When
      final sut = SecureStorage(storage);

      // Then
      expect(sut, isNotNull);
    });

    group('.clear()', () {
      test('Should call underlying storage', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(storage.deleteAll()).thenAnswer((_) async => ());

        await sut.clear();

        // Then
        verify(storage.deleteAll()).called(1);
      });

      test('Should throw an Storage exception', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(storage.deleteAll()).thenThrow(Exception());

        // Then
        expect(sut.clear, throwsA(isA<StorageException>()));
      });
    });

    group('.delete()', () {
      test('Should call underlying storage', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(storage.delete(key: anyNamed('key'))).thenAnswer((_) async => ());

        final hasBeenDeleted = await sut.delete(key: 'value');

        // Then
        verify(storage.delete(key: anyNamed('key'))).called(1);
        expect(hasBeenDeleted, equals(true));
      });

      test('Should return false on Storage exception', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(storage.delete(key: anyNamed('key'))).thenThrow(Exception());

        final hasBeenDeleted = await sut.delete(key: 'key');

        // Then
        expect(hasBeenDeleted, equals(false));
      });
    });

    group('.read()', () {
      test('Should call underlying storage', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(
          storage.read(key: anyNamed('key')),
        ).thenAnswer((_) async => 'value');

        final value = await sut.read(key: 'key');

        // Then
        verify(storage.read(key: anyNamed('key'))).called(1);
        expect(value, equals('value'));
      });

      test('Should throw an Storage exception', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(storage.read(key: anyNamed('key'))).thenThrow(Exception());

        // Then
        expect(() => sut.read(key: 'key'), throwsA(isA<StorageException>()));
      });
    });

    group('.write()', () {
      test('Should call underlying storage', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(
          storage.write(key: anyNamed('key'), value: anyNamed('value')),
        ).thenAnswer((_) async => 'value');

        await sut.write(key: 'key', value: 'value');

        // Then
        verify(
          storage.write(key: anyNamed('key'), value: anyNamed('value')),
        ).called(1);
      });

      test('Should throw an Storage exception', () async {
        // Given
        final sut = SecureStorage(storage);

        // When
        when(
          storage.write(key: anyNamed('key'), value: anyNamed('value')),
        ).thenThrow(Exception());

        // Then
        expect(
          () => sut.write(key: 'key', value: 'value'),
          throwsA(isA<StorageException>()),
        );
      });
    });
  });
}
