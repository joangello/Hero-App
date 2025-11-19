// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:io';

import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('ResultsTests', () {
    test('Can be initialized with success', () {
      // Given, When
      final result = Result<Void, HttpException>(
        failure: const HttpException('message'),
      );

      // Then
      expect(result, isNotNull);
      expect(result.failure, isA<HttpException>());
      expect(result.isFailure, true);
      expect(result.isSuccess, false);
    });

    test('Can be initialized with success', () {
      // Given, When
      final result = Result<Void, Exception>(success: const Void());

      // Then
      expect(result, isNotNull);
      expect(result.isFailure, false);
      expect(result.isSuccess, true);
      expect(result.success, isA<Void>());
    });

    group('.mapError()', () {
      test('Should convert error to new object error', () {
        // Given
        final result = Result<Void, Exception>.failure(
          const HttpException('Request failed'),
        );

        // When
        final newResult = result.mapError(
          (error) => CreateURLRequestException(error: error),
        );

        // Then
        expect(newResult.isFailure, true);
        expect(newResult.failure, isA<CreateURLRequestException>());
      });

      test('Should return result of type success if failure is null ', () {
        // Given
        final result = Result.success('success');

        // When
        final newResult = result.mapError(
          (error) => CreateURLRequestException(error: error),
        );

        // Then
        expect(newResult.failure, isNull);
        expect(newResult.success, equals('success'));
      });
    });

    group('.mapSuccess()', () {
      test('Should convert success to new object succes', () {
        // Given
        final result = Result.success('success');

        // When
        final newResult = result.mapSuccess((success) => const Void());

        // Then
        expect(newResult.isSuccess, true);
        expect(newResult.success, isA<Void>());
      });

      test('Should return result of type failure if success is null', () {
        // Given
        final result = Result<Void, Exception>.failure(
          const HttpException('Request failed'),
        );

        // When
        final newResult = result.mapSuccess((success) => '');

        // Then
        expect(newResult.failure, isA<HttpException>());
        expect(newResult.isFailure, true);
        expect(newResult.success, isNull);
      });
    });
  });
}
