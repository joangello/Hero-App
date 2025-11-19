// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:formz/formz.dart';

import '../validations.dart';

/// Name Form Input Validation Error
enum NameValidationError {
  /// Name is invalid (generic validation error)
  invalid,
}

/// {@template name}
/// A Dart class representing a name with validation capabilities.
/// {@endtemplate}
class Name extends FormInput<String, NameValidationError> {
  //#region Initializers

  /// {@macro name}
  const Name.pure() : super(const _Name.pure());

  /// {@macro name}
  Name.dirty([String value = '']) : super(_Name.dirty(value));

  //#endregion

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [validator.value];
}

class _Name extends FormzInput<String, NameValidationError> {
  //#region Initializers

  /// {@macro name}
  const _Name.pure() : super.pure('');

  /// {@macro name}
  const _Name.dirty([super.value = '']) : super.dirty();

  //#endregion

  /// The regex to use when validating the name.
  static final _nameRegExp = RegExp(
    r"^[\p{L} ,.'-]*$",
    caseSensitive: false,
    dotAll: true,
    unicode: true,
  );

  //#region Overriden methods

  @override
  NameValidationError? validator(String value) {
    return value.isEmpty
        ? NameValidationError.invalid
        : _nameRegExp.hasMatch(value)
        ? null
        : NameValidationError.invalid;
  }

  //#endregion
}
