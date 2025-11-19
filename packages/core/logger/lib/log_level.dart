// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

/// {@template log_level}
/// Represents different log levels used in logging messages.
///
/// Log levels provide a way to categorize log messages based on their severity
/// or informational content. Each log level has an associated priority value
/// and a raw value. The priority value helps determine the severity of the
/// message, and the raw value is a string representation of the log level.
/// {@endtemplate}
class LogLevel implements Comparable<LogLevel> {
  //#region Initializers

  /// {@macro log_level}
  const LogLevel({
    /// The corresponding value of the raw type.
    required this.rawValue,

    /// The priority value.
    this.priority = 0,
  });

  //#endregion

  /// The priority value.
  final int priority;

  /// The corresponding value of the raw type.
  final String rawValue;

  /// Appropriate for critical error conditions that usually require immediate
  /// attention. When a `critical` message is logged, the logging backend
  /// (`LogDestination`) is free to perform more heavy-weight operations to
  /// capture system state (such as capturing stack traces) to facilitate
  /// debugging.
  static const critical = LogLevel(rawValue: 'CRITICAL', priority: 6);

  /// Appropriate for messages that contain information normally of use only
  /// when debugging a program.
  static const debug = LogLevel(rawValue: 'DEBUG', priority: 1);

  /// Appropriate for error conditions.
  static const error = LogLevel(rawValue: 'ERROR', priority: 5);

  /// Appropriate for informational messages.
  static const info = LogLevel(rawValue: 'INFO', priority: 2);

  /// Appropriate for conditions that are not error conditions, but that may
  /// require special handling.
  static const notice = LogLevel(rawValue: 'NOTICE', priority: 3);

  /// Appropriate for messages that contain information normally of use only
  ///  when tracing the execution of a program.
  static const trace = LogLevel(rawValue: 'TRACE');

  /// Appropriate for messages that are not error conditions, but more severe
  /// than `.notice`.
  static const warning = LogLevel(rawValue: 'WARNING', priority: 4);

  //#region Comparable

  /// Compares this object to another object.
  ///
  /// Returns a value like a [Comparator] when comparing `this` to [other].
  /// That is, it returns a negative integer if `this` is ordered before
  /// [other], a positive integer if `this` is ordered after [other],
  /// and zero if `this` and [other] are ordered together.
  ///
  /// The [other] argument must be a value that is comparable to this object.
  @override
  int compareTo(LogLevel other) {
    return priority.compareTo(other.priority);
  }

  /// Less than operator implementation.
  bool operator <(LogLevel other) => compareTo(other) < 0;

  /// Greater than operator implementation.
  bool operator >(LogLevel other) => compareTo(other) > 0;

  //#endregion
}
