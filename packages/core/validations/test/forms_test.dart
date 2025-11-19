// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:test/test.dart';
import 'package:validations/validations.dart';

void main() {
  group('FormsInputTests', () {
    group('validate', () {
      test('Returns invalid status on validation', () {
        // Given
        final name = Name.dirty('(invalid name');
        const name1 = Name.pure();

        // When
        final status = Forms.validate([name, name1]);

        // Then
        expect(status, FormInputStatus.invalid);
      });

      test('Returns valid status on validation', () {
        // Given
        final name = Name.dirty('valid name');
        final name1 = Name.dirty('another valid name');

        // When
        final status = Forms.validate([name, name1]);

        // Then
        expect(status, FormInputStatus.valid);
      });
    });
  });
}
