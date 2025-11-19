// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

/// Enum representing the reasons for serialization failure.
enum SerializationFailureReason {
  /// A custom response serializer failed due to the associated `Error`.
  customSerializationFailed,

  /// The server response contained no data or the data was empty.
  inputDataNilOrEmpty,

  /// Generic serialization failed for an empty response that wasn't type
  /// `Empty` but instead the associated type.
  invalidEmptyResponse,

  /// JSON serialization failed with an underlying system error during
  /// the encoding process.
  jsonSerializationFailed,
}

/// {@template connection_exception}
/// Represents an error that occurs during a connection.
/// {@endtemplate}
class ConnectionException implements Exception {
  //#region Instance methods

  /// {@macro connection_exception}
  const ConnectionException({
    /// The underliying error.
    this.error,
  });

  //#endregion

  /// The underliying error.
  final Object? error;

  //#region Overriden methods

  @override
  String toString() => error.toString();

  //#endregion
}

/// {@template create_url_request_exception}
/// Subclass of [ConnectionException]
///
/// Request threw an error in createURLRequest().
/// {@endtemplate}
class CreateURLRequestException extends ConnectionException {
  //#region Instance methods

  /// {@macro create_url_request_exception}
  const CreateURLRequestException({
    /// The underliying error.
    super.error,
  });

  //#endregion
}

/// {@template custom_response_validation_exception}
/// Subclass of [ConnectionException]
///
/// Custom response validation failed due to the associated [Exception].
/// {@endtemplate}
class CustomResponseValidationException extends ConnectionException {
  //#region Instance methods

  /// {@macro custom_response_validation_exception}
  const CustomResponseValidationException({
    /// The underliying error.
    super.error,
  });

  //#endregion
}

/// {@template request_cancelled_exception}
/// Subclass of [ConnectionException]
///
/// Request has been explicitly cancelled.
/// {@endtemplate}
class RequestCancelledException extends ConnectionException {
  //#region Instance methods

  /// {@macro request_cancelled_exception}
  const RequestCancelledException({
    /// The underliying error.
    super.error = 'Expliticly cancelled request',
  });

  //#endregion
}

/// {@template request_failed_exception}
/// Subclass of [ConnectionException]
///
/// Request has failed in the execution.
/// {@endtemplate}
class RequestFailedException extends ConnectionException {
  //#region Instance methods

  /// {@macro request_failed_exception}
  const RequestFailedException({
    /// The underliying error.
    super.error,
  });

  //#endregion
}

/// {@template request_retry_failed}
/// Subclass of [ConnectionException]
///
/// Request has failed in the retry.
/// {@endtemplate}
class RequestRetryFailed extends ConnectionException {
  //#region Instance methods

  /// {@macro request_retry_failed}
  const RequestRetryFailed({
    /// The underliying error.
    super.error,
  });

  //#endregion
}

/// {@template response_validation_unacceptable_status_code_exception}
/// Subclass of [ConnectionException]
///
/// Status code validation failed.
/// {@endtemplate}
class ResponseValidationUnacceptableStatusCodeException
    extends ConnectionException {
  //#region Instance methods

  /// {@macro response_validation_unacceptable_status_code_exception}
  const ResponseValidationUnacceptableStatusCodeException(
    /// The unnaccepted status code.
    this.statusCode,
  ) : super(error: 'Unacceptable status code: $statusCode');

  //#endregion

  /// The unnaccepted status code.
  final int statusCode;
}

/// {@template serialization_failed_exception}
/// Subclass of [ConnectionException]
///
/// Response serialization failed.
/// {@endtemplate}
class SerializationFailedException extends ConnectionException {
  //#region Instance methods

  /// {@macro serialization_failed_exception}
  const SerializationFailedException({
    /// The reason of the serialization failure.
    required this.reason,

    /// The underliying error.
    super.error,
  });

  //#endregion

  /// The serializon reason.
  final SerializationFailureReason reason;
}
