// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:formz/formz.dart';

import '../validations.dart';

/// Password Form Input Validation Error
enum PasswordValidationError {
  /// Password is invalid (generic validation error)
  invalid,

  /// Password is invalid for lowerCase(generic validation error)
  invalidLowerCase,

  /// Password is invalid for mayus(generic validation error)
  invalidMayus,

  /// Password is invalid for number (generic validation error)
  invalidNumber,

  /// Password is invalid for symbol (generic validation error)
  invalidSymbol,
}

/// {@template password}
/// A Dart class representing an password with validation capabilities.
/// {@endtemplate}
class Password extends FormInput<String, PasswordValidationError> {
  //#region Initializers

  /// {@macro password}
  Password.pure() : super(_Password.pure());

  /// {@macro password}
  Password.dirty([String value = '']) : super(_Password.dirty(value));

  //#endregion

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [validator.value];
}

class _Password extends FormzInput<String, PasswordValidationError> {
  //#region Initializers

  /// {@macro password}
  _Password.pure() : super.pure('');

  /// {@macro password}
  _Password.dirty([super.value = '']) : super.dirty();

  //#endregion

  /// Regex validating the existence of the mayus character.
  final RegExp _regExpLowerCase = RegExp('(?=.*?[a-z])');

  /// Regex validating the existence of the mayus character.
  final RegExp _regExpMayus = RegExp('(?=.*?[A-Z])');

  /// Regex validating the existence of a number.
  final RegExp _regExpNumber = RegExp('[0-9]', caseSensitive: false);

  /// Regex validating the existence of a symbol.
  final RegExp _regExpSymbol = RegExp(
    r'(?=.[$@$!%* #+=()^?&])',
    caseSensitive: false,
  );

  //#region Overriden methods

  @override
  PasswordValidationError? validator(String value) {
    if (_regExpMayus.allMatches(value).isEmpty) {
      return PasswordValidationError.invalidMayus;
    }

    if (_regExpNumber.allMatches(value).isEmpty) {
      return PasswordValidationError.invalidNumber;
    }

    if (_regExpSymbol.allMatches(value).isEmpty) {
      return PasswordValidationError.invalidSymbol;
    }

    if (_regExpLowerCase.allMatches(value).isEmpty) {
      return PasswordValidationError.invalidLowerCase;
    }

    return null;
  }

  //#endregion
}
