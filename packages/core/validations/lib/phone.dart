// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:formz/formz.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

import '../validations.dart';

/// Phone Form Input Validation Error
enum PhoneValidationError {
  /// Phone number is invalid (generic validation error).
  invalid,
}

/// {@template phone}
/// A Dart class representing a phone number with validation capabilities.
/// {@endtemplate}
class Phone extends FormInput<String, PhoneValidationError> {
  //#region Initializers

  /// {@macro phone}
  const Phone.pure() : super(const _Phone.pure());

  /// {@macro phone}
  Phone.dirty([String value = '']) : super(_Phone.dirty(value));

  //#endregion

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [validator.value];
}

class _Phone extends FormzInput<String, PhoneValidationError> {
  //#region Initializers

  /// {@macro phone}
  const _Phone.pure() : super.pure('');

  /// {@macro phone}
  const _Phone.dirty([super.value = '']) : super.dirty();

  //#endregion

  //#region Overriden methods

  @override
  PhoneValidationError? validator(String value) {
    try {
      final phoneNumber = PhoneNumber.parse(value);

      return phoneNumber.isValid() ? null : PhoneValidationError.invalid;
    } catch (_) {
      return PhoneValidationError.invalid;
    }
  }

  //#endregion
}
