/// {@template heroes_http_exception}
/// An exception that represents an error occurring during an HTTP request.
///
/// [HeroesHttpException] is used to capture and throw errors that occur during
/// HTTP requests. It holds the underlying error and the relevant stack trace,
/// making it easier to trace the source of the problem. This class implements
/// the [Exception] interface and can be thrown and caught like any other Dart
/// exception.
/// {@endtemplate}
class HeroesHttpException implements Exception {
  //#region Initializer

  /// {@macro heroes_http_exception}
  const HeroesHttpException(
    /// The underlying error that occurred.
    this.error,

    /// The relevant stack trace.
    this.stackTrace,
  );

  //#endregion

  //#region Properties

  /// The underlying error that occurred.
  final Object error;

  /// The relevant stack trace.
  final StackTrace stackTrace;

  //#endregion

  /// A string representation of this object.
  @override
  String toString() => error.toString();
}
