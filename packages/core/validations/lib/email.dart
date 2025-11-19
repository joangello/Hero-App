// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:formz/formz.dart';

import '../validations.dart';

/// Email Address Form Input Validation Error
enum EmailValidationError {
  /// Email Address is invalid (generic validation error)
  invalid,
}

/// {@template email}
/// A Dart class representing an email address with validation capabilities.
/// {@endtemplate}
class Email extends FormInput<String, EmailValidationError> {
  //#region Initializers

  /// {@macro email}
  const Email.pure() : super(const _Email.pure());

  /// {@macro email}
  Email.dirty([String value = '']) : super(_Email.dirty(value));

  //#endregion

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [validator.value];
}

class _Email extends FormzInput<String, EmailValidationError> {
  //#region Initializers

  /// {@macro email}
  const _Email.pure() : super.pure('');

  /// {@macro email}
  const _Email.dirty([super.value = '']) : super.dirty();

  //#endregion

  /// The regex to use when validating the email.
  static final _regExp = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    caseSensitive: false,
  );

  //#region Overriden methods

  @override
  EmailValidationError? validator(String value) {
    return value.isEmpty
        ? EmailValidationError.invalid
        : _regExp.hasMatch(value)
        ? null
        : EmailValidationError.invalid;
  }

  //#endregion
}
