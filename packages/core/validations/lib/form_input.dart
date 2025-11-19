// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

/// Enum representing the status of a form input at any given point in time.
enum FormInputStatus {
  /// The form input is not valid.
  invalid,

  /// The form input has not been touched.
  pure,

  /// The form submission failed.
  submissionFailure,

  /// The form is in the process of being submitted.
  submissionInProgress,

  /// The form has been submitted successfully.
  submissionSuccess,

  /// The form input is valid.
  valid,
}

/// {@template form_input}
/// The Base class for all forms inputs.
/// {@endtemplate}
abstract class FormInput<T, E> extends Equatable {
  //#region Initializers

  /// {@macro form_input}
  const FormInput(this.validator);

  //#endregion

  /// The underlying validation to execute.
  final FormzInput<T, E> validator;

  /// Returns a validation error if the [FormInput] is invalid.
  /// Returns `null` if the [FormInput] is valid.
  E? get error => validator.error;

  /// Returns true if the current [FormInput]
  /// needs to display the underlying error
  bool get hasError => status != FormInputStatus.pure && error != null;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props;

  /// The [FormInputStatus] which can be one of the following:
  /// * [FormInputStatus.pure]
  ///   - if the input has not been modified.
  /// * [FormInputStatus.invalid]
  ///   - if the input has been modified and validation failed.
  /// * [FormInputStatus.valid]
  ///   - if the input has been modified and validation succeeded.
  FormInputStatus get status {
    if (validator.isPure) {
      return FormInputStatus.pure;
    }

    if (validator.isValid) {
      return FormInputStatus.valid;
    }

    return FormInputStatus.invalid;
  }

  /// The value of the given [FormInput].
  T get value => validator.value;
}

/// {@template forms}
/// Class which contains methods that help manipulate and manage
/// [FormInputStatus] and [FormInput] instances.
/// {@endtemplate}
class Forms {
  /// Returns a [FormInputStatus] given a list of [FormInput]s.
  static FormInputStatus validate(List<FormInput> inputs) {
    return inputs.any((input) => input.validator.isNotValid)
        ? FormInputStatus.invalid
        : FormInputStatus.valid;
  }
}
