// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:formz/formz.dart';

import '../validations.dart';

/// Required Form Input Validation Error
enum RequiredValidationError {
  /// Input is invalid (generic validation error)
  invalid,
}

/// {@template required}
/// A Dart class representing a required value with validation capabilities.
/// {@endtemplate}
class Required extends FormInput<String, RequiredValidationError> {
  //#region Initializers

  /// {@macro required}
  const Required.pure() : super(const _Required.pure());

  /// {@macro required}
  Required.dirty([String value = '']) : super(_Required.dirty(value));

  //#endregion

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [validator.value];
}

/// {@template required}
/// Reusable apartment form input.
/// {@endtemplate}
class _Required extends FormzInput<String, RequiredValidationError> {
  //#region Initializers

  /// {@macro required}
  const _Required.pure() : super.pure('');

  /// {@macro required}
  const _Required.dirty([super.value = '']) : super.dirty();

  //#endregion

  //#region Overriden methods

  @override
  RequiredValidationError? validator(String value) {
    if (value.trim().isNotEmpty || value.isNotEmpty) return null;

    return RequiredValidationError.invalid;
  }

  //#endregion
}
