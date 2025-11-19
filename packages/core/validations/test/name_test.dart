// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:test/test.dart';
import 'package:validations/validations.dart';

void main() {
  const invalidName = '(asd';
  const nameString = 'name';

  group('NameTests', () {
    group('constructors', () {
      test('Pure creates a valid instance', () {
        // Given
        const name = Name.pure();

        // When, Then
        expect(name.value, isEmpty);
        expect(name.status, FormInputStatus.pure);
      });

      test('Dirty creates a valid instance', () {
        // Given
        final name = Name.dirty(nameString);

        // When, Then
        expect(name.value, nameString);
        expect(name.status, FormInputStatus.valid);
      });
    });

    group('.props', () {
      test('Should support equality', () {
        // Given
        final name = Name.dirty(nameString);

        // When, Then
        expect(name, equals(Name.dirty(nameString)));
      });

      test('Should not be equals', () {
        // Given
        final name = Name.dirty('nameString');

        // When, Then
        expect(name, isNot(equals(Name.dirty(nameString))));
      });
    });

    group('validator', () {
      test('Returns a invalid error when Name is empty', () {
        // Given
        final name = Name.dirty();

        // When, Then
        expect(name.error, NameValidationError.invalid);
        expect(name.status, FormInputStatus.invalid);
      });

      test('Returns a invalid error when Name has invalid characters', () {
        // Given
        final name = Name.dirty(invalidName);

        // When, Then
        expect(name.error, NameValidationError.invalid);
        expect(name.hasError, isTrue);
        expect(name.status, FormInputStatus.invalid);
      });

      test('Should be valid when Name is valid', () {
        // Given
        final name = Name.dirty(nameString);

        // When, Then
        expect(name.error, isNull);
        expect(name.hasError, isFalse);
        expect(name.status, FormInputStatus.valid);
      });
    });
  });
}
