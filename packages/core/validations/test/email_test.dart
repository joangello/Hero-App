// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:test/test.dart';
import 'package:validations/validations.dart';

void main() {
  const emailString = 'jhon.doe@gmail.com';
  const invalidEmail = 'jhondoegmail.com';

  group('EmailTests', () {
    group('constructors', () {
      test('Pure should create a valid instance', () {
        // Given
        const email = Email.pure();

        // When, Then
        expect(email.value, isEmpty);
        expect(email.status, FormInputStatus.pure);
      });

      test('Dirty should create a valid instance', () {
        // Given
        final email = Email.dirty(emailString);

        // When, Then
        expect(email.value, emailString);
        expect(email.status, FormInputStatus.valid);
      });
    });

    group('.props', () {
      test('Should support equality', () {
        // Given
        final email = Email.dirty(emailString);

        // When, Then
        expect(email, equals(Email.dirty(emailString)));
      });

      test('Should not be equals', () {
        // Given
        final email = Email.dirty('emailString');

        // When, Then
        expect(email, isNot(equals(Email.dirty(emailString))));
      });
    });

    group('validator', () {
      test('Returns a invalid error when Email is empty', () {
        // Given
        final email = Email.dirty();

        // When, Then
        expect(email.error, EmailValidationError.invalid);
        expect(email.status, FormInputStatus.invalid);
      });

      test('Returns a invalid error when has invalid email address', () {
        // Given
        final email = Email.dirty(invalidEmail);

        // When, Then
        expect(email.error, EmailValidationError.invalid);
        expect(email.hasError, isTrue);
        expect(email.status, FormInputStatus.invalid);
      });

      test('Should be valid when Email is valid', () {
        // Given
        final email = Email.dirty(emailString);

        // When, Then
        expect(email.error, isNull);
        expect(email.hasError, isFalse);
        expect(email.status, FormInputStatus.valid);
      });
    });
  });
}
