// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'log_destination.dart';
import 'log_level.dart';

extension _StackTraceX on StackTrace {
  /// Returns the package name inferred from the stack trace.
  ///
  /// This method parses the stack trace generated during the execution and
  /// attempts to extract the package name from the source URL information in
  /// the stack frames. If successful, it returns the package name; otherwise,
  /// it returns 'Unknown'.
  String get source {
    final components = toString().split('\n');

    for (final component in components) {
      final source = RegExp(
        r'package:([a-zA-Z_][a-zA-Z\d_]*)/',
      ).firstMatch(component);

      if (source != null) {
        return source.group(1)!;
      }
    }

    return 'Unknown';
  }
}

/// {@template logger}
/// A [Logger] is the central . Its central function is to emit log messages
/// using one of the methods corresponding to a log level.
///
/// [Logger]`s are value types with respect to the [logLevel] and the [Metadata]
/// (as well as the immutable [label] and the selected ``LogDestination``).
/// Therefore, `Logger`s are suitable to be passed around between libraries if
/// you want to preserve metadata across libraries.
/// {@endtemplate}
class Logger {
  //#region Initializers

  /// {@macro logger}
  Logger({
    /// An identifier of the creator of this [Logger].
    required this.label,

    /// The log destination.
    required LogDestination destination,
  }) : _destination = destination;

  //#endregion

  /// The log destination.
  final LogDestination _destination;

  /// An identifier of the creator of this [Logger].
  final String label;

  /// Get the log level configured for this [Logger].
  LogLevel get logLevel => _destination.logLevel;

  /// Set the log level configured for this [Logger].
  set logLevel(LogLevel value) {
    _destination.logLevel = value;
  }

  //#region Instance methods

  /// Log a message passing with the [Logger/Level/critical] log level.
  ///
  /// .critical messages will always be logged.
  void critical({
    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    log(
      level: LogLevel.critical,
      message: message,
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log a message passing with the [Logger/Level/debug] log level.
  ///
  /// If .debug is at least as severe as the [Logger.logLevel],
  /// it will be logged, otherwise nothing will happen.
  void debug({
    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    log(
      level: LogLevel.debug,
      message: message,
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log a message passing with the [Logger/Level/error] log level.
  ///
  /// If .error is at least as severe as the [Logger.logLevel],
  /// it will be logged, otherwise nothing will happen.
  void error({
    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    log(
      level: LogLevel.error,
      message: message,
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log a message passing with the [Logger/Level/info] log level.
  ///
  /// If the [logLevel] passed to this method is more severe than the
  /// [Logger.logLevel], it will be logged, otherwise nothing will happen.
  void info({
    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    log(
      level: LogLevel.info,
      message: message,
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log a message passing the log level as a parameter.
  ///
  /// If the `logLevel` passed to this method is more severe than the
  /// [Logger.logLevel], it will be logged, otherwise nothing will happen.
  void log({
    /// The log level the message was logged at.
    required LogLevel level,

    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    _destination.log(
      level: level,
      message: message,
      source: source ?? (stackTrace ?? StackTrace.current).source,
      metadata: metadata,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log a message passing with the [Logger/Level/notice] log level.
  void notice({
    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    log(
      level: LogLevel.notice,
      message: message,
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log a message passing with the [Logger/Level/trace] log level.
  ///
  /// If .trace is at least as severe as the [Logger.logLevel],
  /// it will be logged, otherwise nothing will happen.
  void trace({
    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    log(
      level: LogLevel.trace,
      message: message,
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log a message passing with the [Logger/Level/warning] log level.
  ///
  /// If .warning is at least as severe as the [Logger.logLevel],
  /// it will be logged, otherwise nothing will happen.
  void warning({
    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    String? source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    log(
      level: LogLevel.warning,
      message: message,
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  //#endregion

  //#region Operators

  /// Gets logging metadata for the given [metadataKey].
  MetadataValue? operator [](
    /// The key for the metadata item.
    String metadataKey,
  ) {
    return _destination[metadataKey];
  }

  /// Add, remove, or change the logging metadata.
  void operator []=(
    /// The key for the metadata item.
    String metadataKey,

    /// The value for the metadata item.
    MetadataValue value,
  ) {
    _destination[metadataKey] = value;
  }

  //#endregion
}
