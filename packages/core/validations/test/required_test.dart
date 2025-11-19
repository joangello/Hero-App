// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:test/test.dart';
import 'package:validations/validations.dart';

void main() {
  const requiredString = 'required';

  group('RequiredTests', () {
    group('constructors', () {
      test('Pure should create a valid instance', () {
        // Given
        const required = Required.pure();

        // When, Then
        expect(required.value, isEmpty);
        expect(required.status, FormInputStatus.pure);
      });

      test('Dirty should create a valid instance', () {
        // Given
        final required = Required.dirty(requiredString);

        // When, Then
        expect(required.value, requiredString);
        expect(required.status, FormInputStatus.valid);
      });
    });

    group('.props', () {
      test('Should support equality', () {
        // Given
        final required = Required.dirty(requiredString);

        // When, Then
        expect(required, equals(Required.dirty(requiredString)));
      });

      test('Should not be equals', () {
        // Given
        final required = Required.dirty('requiredString');

        // When, Then
        expect(required, isNot(equals(Required.dirty(requiredString))));
      });
    });

    group('validator', () {
      test('Returns an invalid error when there is an empty value', () {
        // Given
        final required = Required.dirty();

        // When, Then
        expect(required.error, RequiredValidationError.invalid);
        expect(required.hasError, isTrue);
        expect(required.status, FormInputStatus.invalid);
      });

      test('Should be valid when the value is not empty', () {
        // Given
        final required = Required.dirty(requiredString);

        // When, Then
        expect(required.error, isNull);
        expect(required.hasError, isFalse);
        expect(required.status, FormInputStatus.valid);
      });
    });
  });
}
