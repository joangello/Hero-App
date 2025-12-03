import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:network/network.dart';

/// {@template heroes_validation_exception}
/// An exception that represents a validation error during data processing.
///
/// [HeroesValidationException] is used to indicate that a validation error has
/// occurred, typically when certain conditions or rules are not met. It stores
/// the reason for the validation failure, which can be provided directly or
/// loaded from a JSON response. This class implements the [Exception] interface
/// and can be thrown and caught like any other Dart exception.
/// {@endtemplate}
class HeroesValidationException extends Equatable implements Exception {
  //#region Initializers

  /// {@macro heroes_validation_exception}
  const HeroesValidationException({required this.error});

  /// {@macro heroes_validation_exception}
  HeroesValidationException.fromJson(Map json)
    : error = BonesServiceError.fromJson(json['error'] as Map<String, dynamic>);

  //#endregion

  /// A type containing detailed error information.
  final BonesServiceError error;

  //#region Properties

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [error];

  //#endregion

  //#region Overridden methods

  @override
  String toString() => error.toString();

  //#endregion
}

/// {@template  heroes_field_error}
/// A model representing a validation error related to a specific form field.
///
/// This is typically used when a backend service returns field-specific
/// validation issues during a failed request.
/// {@endtemplate}
class BonesFieldError extends Equatable {
  //#region Initializers

  /// {@macro  heroes_field_error}
  const BonesFieldError({required this.field, required this.issue});

  /// {@macro  heroes_field_error}
  BonesFieldError.fromJson(Map json)
    : field = json['field'] as String,
      issue = json['issue'] as String;

  //#endregion

  //#region Properties

  /// The name of the field that caused the validation error.
  final String field;

  /// A unique error code or reason describing the issue.
  final String issue;

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [field, issue];

  //#endregion
}

/// {@template  heroes_service_error}
/// A general error thrown by Bones services when an error occurs.
///
/// This exception encapsulates error metadata such as a code, message, and
/// optional field-level validation issues. It's designed to provide
/// user-friendly and developer-readable error information.
/// {@endtemplate}
class BonesServiceError extends Equatable {
  //#region Initializers

  /// {@macro  heroes_service_error}
  const BonesServiceError({
    required this.code,
    required this.message,
    this.details,
  });

  /// {@macro  heroes_service_error}
  BonesServiceError.fromJson(Map<String, dynamic> json)
    : code = json['code'] as String,
      message = json['message'] as String,
      details = (json['details'] as List<Map<String, dynamic>>?)
          ?.map(BonesFieldError.fromJson)
          .toList();

  //#endregion

  //#region Properties

  /// A unique error code representing the type of error.
  final String code;

  /// Optional detailed field-specific validation errors.
  final List<BonesFieldError>? details;

  /// A human-readable reason for the error.
  final String message;

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [code, details, message];

  //#endregion

  //#region Overridden methods

  @override
  String toString() => message;

  //#endregion
}

/// {@template heroes_client_request_validator}
/// A utility class for validating HTTP responses in the Bones framework.
///
/// [HeroesClientRequestValidator] provides static methods to validate HTTP
/// responses and ensure they meet the acceptable criteria, such as having a
/// valid status code or containing properly formatted data. If the validation
/// fails, a [HeroesValidationException] is returned. Otherwise, the result is
/// marked as successful.
///
/// ### Example usage:
/// ```dart
/// final response = await client.get('/endpoint');
/// final result = BonesClientValidator.validate(response, response.data);
///
/// result.when(
///   success: (_) => print('Response is valid'),
///   failure: (error) => print('Validation error: ${error.reason}'),
/// );
/// ```
/// {@endtemplate}
class HeroesClientRequestValidator {
  /// The acceptable status code for the response.
  static final _acceptableStatusCodes = List.generate(
    99,
    (index) => 200 + index,
  );

  //#region Static methods

  /// Validates the [response] returned from the request.
  static Result<Void, HeroesValidationException> validate(
    HTTPResponse response,
    List<int>? data,
  ) {
    if (data == null || _acceptableStatusCodes.contains(response.statusCode)) {
      return Result.success(const Void());
    }

    try {
      final string = utf8.decode(data);
      final jsonObject = jsonDecode(string) as Map<String, dynamic>;
      final exception = HeroesValidationException.fromJson(jsonObject);

      return Result.failure(exception);
    } catch (_) {}

    return Result.success(const Void());
  }

  //#endregion
}
