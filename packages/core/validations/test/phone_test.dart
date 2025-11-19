// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:test/test.dart';
import 'package:validations/validations.dart';

void main() {
  group('PhoneTests', () {
    group('constructors', () {
      test('Pure should create a valid instance', () {
        // Given
        const sut = Phone.pure();

        // When, Then
        expect(sut.value, isEmpty);
        expect(sut.status, FormInputStatus.pure);
      });

      test('Dirty should create a valid instance', () {
        // Given
        final email = Phone.dirty('+919955059057');

        // When, Then
        expect(email.value, '+919955059057');
        expect(email.status, FormInputStatus.valid);
      });
    });

    group('.props', () {
      test('Should support equality', () {
        // Given
        final sut = Phone.dirty('+919955059057');

        // When, Then
        expect(sut, equals(Phone.dirty('+919955059057')));
      });

      test('Should not be equals', () {
        // Given
        final sut = Phone.dirty('+919955059057');

        // When, Then
        expect(sut, isNot(equals(Phone.dirty('+919955059058'))));
      });
    });

    group('validator', () {
      test('Returns a invalid error when Phone is empty', () {
        // Given
        final phone = Phone.dirty();

        // When, Then
        expect(phone.error, PhoneValidationError.invalid);
        expect(phone.status, FormInputStatus.invalid);
      });

      test('Returns a invalid error when the phone number is invalid', () {
        // Given
        final sut = Phone.dirty('invalidPhoneNumber');

        // When, Then
        expect(sut.error, PhoneValidationError.invalid);
        expect(sut.hasError, isTrue);
        expect(sut.status, FormInputStatus.invalid);
      });

      test('Should be valid when Phone number is valid', () {
        // Given
        final sut = Phone.dirty('+919955059058');

        // When, Then
        expect(sut.error, isNull);
        expect(sut.hasError, isFalse);
        expect(sut.status, FormInputStatus.valid);
      });
    });
  });
}
