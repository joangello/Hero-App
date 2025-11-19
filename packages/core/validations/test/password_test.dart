// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:test/test.dart';
import 'package:validations/validations.dart';

void main() {
  const invalidMayus = '2024apptesting!';
  const invalidNumber = 'AppTesting!';
  const invalidSymbol = '2024AppTesting';
  const passwordString = '2024AppTesting!';

  group('PasswordTests', () {
    group('constructors', () {
      test('Pure should create a valid instance', () {
        // Given
        final password = Password.pure();

        // When, Then
        expect(password.value, isEmpty);
        expect(password.status, FormInputStatus.pure);
      });

      test('Dirty should create a valid instance', () {
        // Given
        final password = Password.dirty(passwordString);

        // When, Then
        expect(password.value, passwordString);
        expect(password.status, FormInputStatus.valid);
      });
    });

    group('.props', () {
      test('Should support equality', () {
        // Given
        final password = Password.dirty(invalidMayus);

        // When, Then
        expect(password, equals(Password.dirty(invalidMayus)));
      });

      test('Should not be equals', () {
        // Given
        final password = Password.dirty('invalidMayus');

        // When, Then
        expect(password, isNot(equals(Password.dirty(invalidMayus))));
      });
    });

    group('validator', () {
      test('Returns invalidMayus error when the password '
          'does not contains a mayus character', () {
        // Given
        final password = Password.dirty(invalidMayus);

        // When, Then
        expect(password.error, PasswordValidationError.invalidMayus);
        expect(password.hasError, isTrue);
        expect(password.status, FormInputStatus.invalid);
      });

      test('Returns invalidNumber error when the password '
          'does not contains a number', () {
        // Given
        final password = Password.dirty(invalidNumber);

        // When, Then
        expect(password.error, PasswordValidationError.invalidNumber);
        expect(password.hasError, isTrue);
        expect(password.status, FormInputStatus.invalid);
      });

      test('Returns invalidSymbol error when the password '
          'does not contains a symbol', () {
        // Given
        final password = Password.dirty(invalidSymbol);

        // When, Then
        expect(password.error, PasswordValidationError.invalidSymbol);
        expect(password.hasError, isTrue);
        expect(password.status, FormInputStatus.invalid);
      });

      test('Should be valid when Password is valid', () {
        // Given
        final password = Password.dirty(passwordString);

        // When, Then
        expect(password.error, isNull);
        expect(password.hasError, isFalse);
        expect(password.status, FormInputStatus.valid);
      });
    });
  });
}
