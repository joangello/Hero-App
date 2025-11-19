// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:io';

import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('ConnectionErrorTests', () {
    group('CreateURLRequestFailed', () {
      const sut = CreateURLRequestException(
        error: HttpException('Request failed'),
      );

      test('Should be initialized', () {
        // Given, When, Then
        expect(sut, isNotNull);
        expect(sut, isA<CreateURLRequestException>());
      });

      test('Error object to string message', () {
        // Given, When, Then
        expect(sut.error, isA<HttpException>());
        expect(sut.error.toString(), equals('HttpException: Request failed'));
      });
    });

    group('CustomResponseValidationFailed', () {
      const sut = CustomResponseValidationException(
        error: HttpException('Request failed'),
      );

      test('Should be initialized', () {
        // Given, When, Then
        expect(sut, isNotNull);
        expect(sut, isA<CustomResponseValidationException>());
      });

      test('Error object to string message', () {
        // Given, When, Then
        expect(sut.error, isA<HttpException>());
        expect(sut.toString(), equals('HttpException: Request failed'));
      });
    });

    group('RequestCancelled', () {
      test('Should be initialized', () {
        // Given, When
        const sut = RequestCancelledException();

        // Then
        expect(sut, isNotNull);
        expect(sut, isA<RequestCancelledException>());
        expect(sut.toString(), equals('Expliticly cancelled request'));
      });
    });

    group('RequestFailed', () {
      const sut = RequestFailedException(
        error: HttpException('failed for some reason'),
      );

      test('Should be initialized', () {
        // Given, When, Then
        expect(sut, isNotNull);
        expect(sut, isA<RequestFailedException>());
      });

      test('Error object to string message', () {
        // Given, When, Then
        expect(sut.error, isA<HttpException>());
        expect(sut.toString(), equals('HttpException: failed for some reason'));
      });
    });

    group('RequestRetryFailed', () {
      const sut = RequestRetryFailed(error: 'failed for some reason');

      test('Should be initialized', () {
        // Given, When, Then
        expect(sut, isNotNull);
        expect(sut, isA<RequestRetryFailed>());
      });

      test('Error object to string message', () {
        // Given, When, Then
        expect(sut.toString(), equals('failed for some reason'));
      });
    });

    group('SerializationFailed', () {
      const sut = SerializationFailedException(
        reason: SerializationFailureReason.jsonSerializationFailed,
        error: HttpException('failed for some reason'),
      );

      test('Should be initialized', () {
        // Given, When, Then
        expect(sut, isNotNull);
        expect(sut, isA<SerializationFailedException>());
      });

      test('Error object to string message', () {
        // Given, When, Then
        expect(
          sut.reason,
          equals(SerializationFailureReason.jsonSerializationFailed),
        );
        expect(sut.toString(), equals('HttpException: failed for some reason'));
      });
    });
  });
}
