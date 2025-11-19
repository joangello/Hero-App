// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:io' as io;

import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

import '../logger.dart.dart';

/// Metadata type definition
typedef Metadata = Map<String, MetadataValue>;

/// A extension on [Metadata] to provide additional functionality.
extension MetadataX on Metadata {
  /// Returns a prettified string.
  String prettify() {
    final sortedKeys = keys.toList()..sort();
    return sortedKeys.map((key) => '$key: ${this[key]}').join(', ');
  }
}

extension _LogLevelX on LogLevel {
  /// Returns the emoji for the current `LogLevel`.
  String get emoji {
    switch (this) {
      case LogLevel.critical:
        return '❌';
      case LogLevel.debug:
        return '⚙️';
      case LogLevel.error:
        return '🐛';
      case LogLevel.info:
        return 'ℹ️';
      case LogLevel.notice:
        return '🌐';
      case LogLevel.warning:
        return '⚠️';
      default:
        return '✅';
    }
  }
}

extension _StackTraceX on StackTrace {
  /// Returns the file path associated with the location where the method or
  /// property is called.
  ///
  /// The `file` property extracts the file path from the current call stack,
  /// providing information about the location in the Dart source code where
  /// it is invoked.
  ///
  /// If the file path cannot be determined, the string 'Unknown' is returned.
  String get file {
    final components = toString().split('\n');

    if (components.isEmpty) return 'Unknown';

    final frame = components[1];
    final filePath = RegExp(r'\b\w*\.dart\b').stringMatch(frame);

    return filePath ?? 'Unknown';
  }

  /// Returns the name of the function or method where this property
  /// is accessed.
  ///
  /// This property dynamically extracts the function or method name from the
  /// current stack trace at runtime. It is primarily used for debugging and
  /// logging purposes to identify the source code location where the property
  /// is accessed.
  ///
  /// **Note:** The accuracy of the function name extraction is dependent on the
  /// runtime environment and may not always provide precise results.
  String get function {
    final regex = RegExp(r'#\d+\s+(\S+)\s+\(');
    final match = regex.firstMatch(toString());

    if (match != null && match.groupCount > 0) {
      return match.group(1) ?? 'Unknown';
    }

    return 'Unknown';
  }

  /// Returns the line number of the location where this property is accessed.
  ///
  /// This property dynamically extracts the line number from the current
  /// stack trace at runtime. It is primarily used for debugging and logging
  /// purposes to identify the source code line where the property is accessed.
  ///
  /// **Note:** The accuracy of the line number extraction is dependent on the
  /// runtime environment and may not always provide precise results.
  int get line {
    final components = toString().split('\n');

    if (components.length > 2) {
      final frame = components[2];
      final lineNumber = RegExp(r':(\d+):').firstMatch(frame);

      if (lineNumber != null) {
        return int.parse(lineNumber.group(1)!);
      }
    }

    return -1;
  }
}

/// {@template metadata_value}
/// A logging metadata value. [MetadataValue] is string, array,
/// and dictionary literal convertible.
/// {@endtemplate}
sealed class MetadataValue {}

/// {@template dictionary_metadata_value}
/// Represents a metadata value of [Map] type.
///
/// This class extends [MetadataValue] and provides a specialized implementation
/// for handling [Map] values in logging metadata.
/// {@endtemplate}
@immutable
class DictionaryMetadataValue extends MetadataValue {
  //#region Initializers

  /// {@macro dictionary_metadata_value}
  DictionaryMetadataValue({
    /// The dictionary of metadata values.
    required this.values,
  });

  //#endregion

  /// The dictionary of metadata values.
  final Map<String, MetadataValue> values;

  //#region Overriden methods

  /// A string representation of this object.
  @override
  String toString() {
    return values
        .map((key, value) => MapEntry(key, value.toString()))
        .toString();
  }

  /// Checks if this [DictionaryMetadataValue] is equal to another object.
  ///
  /// Two [DictionaryMetadataValue] instances are considered equal if
  /// their values are equals.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DictionaryMetadataValue && other.values == values;
  }

  /// Returns a hash code for this [DictionaryMetadataValue].
  ///
  /// The hash code is based on the hash code of its string value.
  @override
  int get hashCode => values.hashCode;

  //#endregion
}

/// {@template list_metadata_value}
/// Represents a metadata value of [List] type.
///
/// This class extends [MetadataValue] and provides a specialized implementation
/// for handling [List] values in logging metadata.
/// {@endtemplate}
@immutable
class ListMetadataValue extends MetadataValue {
  //#region Initializers

  /// {@macro list_metadata_value}
  ListMetadataValue({
    /// The array of metadata values.
    required this.values,
  });

  //#endregion

  /// The array of metadata values.
  final List<MetadataValue> values;

  //#region Overriden methods

  /// A string representation of this object.
  @override
  String toString() {
    return values.map((e) => e.toString()).toString();
  }

  /// Checks if this [ListMetadataValue] is equal to another object.
  ///
  /// Two [ListMetadataValue] instances are considered equal if
  /// their values are equal.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ListMetadataValue && other.values == values;
  }

  /// Returns a hash code for this [ListMetadataValue].
  ///
  /// The hash code is based on the hash code of its string value.
  @override
  int get hashCode => values.hashCode;

  //#endregion
}

/// {@template string_metadata_value}
/// Represents a metadata value of type [String].
///
/// This class extends [MetadataValue] and provides a specialized implementation
/// for handling [String] values in logging metadata.
/// {@endtemplate}
@immutable
class StringMetadataValue extends MetadataValue {
  //#region Initializers

  /// {@macro string_metadata_value}
  StringMetadataValue({
    /// The string value.
    required this.value,
  });

  //#endregion

  /// The string value.
  final String value;

  //#region Overriden methods

  /// A string representation of this object.
  @override
  String toString() {
    return value;
  }

  /// Checks if this [StringMetadataValue] is equal to another object.
  ///
  /// Two [StringMetadataValue] instances are considered equal if their
  /// string values are equal.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is StringMetadataValue && other.value == value;
  }

  /// Returns a hash code for this [StringMetadataValue].
  ///
  /// The hash code is based on the hash code of its string value.
  @override
  int get hashCode => value.hashCode;

  //#endregion
}

/// {@template log_destination}
/// The base definiton for a logging destination system.
/// {@endtemplate}
// ignore: one_member_abstracts
abstract class LogDestination {
  //#region Initializers

  /// Factory that makes a [StreamLogDestination] to directs its output
  /// to [io.stdout].
  factory LogDestination.stderr({
    /// An identifier of the creator.
    required String label,
  }) => StreamLogDestination(label: label, sink: StdioOutputStream.stderr);

  /// Factory that makes a [StreamLogDestination] to directs its output
  /// to [io.stdout].
  factory LogDestination.stdout({
    /// An identifier of the creator.
    required String label,
  }) => StreamLogDestination(label: label, sink: StdioOutputStream.stdout);

  //#endregion

  /// Get or set the configured log level.
  LogLevel logLevel = LogLevel.debug;

  /// Get or set the entire metadata storage as a dictionary.
  final Metadata metadata = Metadata();

  /// This method is called when a [LogDestination] must emit a log message.
  void log({
    /// The log level the message was logged at.
    required LogLevel level,

    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    required String source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  });

  //#region Operators

  /// Gets the logging metadata for the given [metadataKey].
  MetadataValue? operator [](
    /// The key for the metadata item.
    String metadataKey,
  );

  /// Add, remove, or change the logging metadata.
  void operator []=(
    /// The key for the metadata item.
    String metadataKey,

    /// The value for the metadata item.
    MetadataValue value,
  );

  //#endregion
}

/// {@template multiplex_log_destination}
/// A pseudo-[LogDestination] that can be used to send messages to
/// multiple other [LogDestination]s.
///
/// ### Effective LogLevel
///
/// When first initialized the multiplex log destination' log level
/// is automatically set to the minimum of all the
/// passed in log destination. This ensures that each of the handlers
/// will be able to log at their appropriate level any log events they
/// might be interested in.
/// {@endtemplate}
class MultiplexLogDestination implements LogDestination {
  //#region Initializers

  /// {@macro multiplex_log_destination}
  MultiplexLogDestination({
    /// An array of `LogDestination`s, each of which will receive the
    /// log messages sent to this `Logger`.
    required List<LogDestination> destinations,
  }) : assert(
         destinations.isNotEmpty,
         'MultiplexLogDestination.destinations MUST NOT be empty',
       ),
       _destinations = destinations,
       _effectiveLogLevel = destinations
           .map((e) => e.logLevel)
           .reduce((min, current) => min < current ? min : current);

  //#endregion

  /// The list of log destinations.
  final List<LogDestination> _destinations;

  /// The effective log level.
  LogLevel _effectiveLogLevel;

  //#region LogDestination

  /// Get the configured log level.
  @override
  LogLevel get logLevel => _effectiveLogLevel;

  /// Get or set the entire metadata storage as a dictionary.
  @override
  final Metadata metadata = Metadata();

  /// Set the configured log level.
  @override
  set logLevel(LogLevel value) {
    for (final destination in _destinations) {
      destination.logLevel = value;
    }

    _effectiveLogLevel = value;
  }

  /// This method is called when a [LogDestination] must emit a log message.
  @override
  void log({
    /// The log level the message was logged at.
    required LogLevel level,

    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    required String source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    for (final destination in _destinations) {
      destination.log(
        level: level,
        message: message,
        metadata: metadata,
        source: source,
        stackTrace: stackTrace,
      );
    }
  }

  /// Gets the logging metadata for the given [metadataKey].
  @override
  MetadataValue? operator [](
    /// The key for the metadata item.
    String metadataKey,
  ) {
    for (final destination in _destinations) {
      final value = destination[metadataKey];
      if (value != null) return value;
    }

    return null;
  }

  /// Add, remove, or change the logging metadata.
  @override
  void operator []=(
    /// The key for the metadata item.
    String metadataKey,

    /// The value for the metadata item.
    MetadataValue value,
  ) {
    for (final destination in _destinations) {
      destination[metadataKey] = value;
    }
  }

  //#endregion
}

/// {@template stream_log_destination}
/// [StreamLogDestination] is a simple implementation of [LogDestination]
/// for directing [Logger] outputs to either stderr or stdout via the
/// factory methods.
///
///  ##Formats
///     - $I = Ignore
///     - $L = Level
///     - $M = Message
///     - $m = Metadata
///     - $F = File name
///     - $f = Function name
///     - $l = Function line
///     - $D = Date
///     - $E =Emoji
///     - $S = Source
/// {@endtemplate}
class StreamLogDestination implements LogDestination {
  //#region Initializers

  /// {@macro stream_log_destination}
  StreamLogDestination({
    /// The label to identify this [StreamLogDestination].
    required this.label,

    /// The sink to write to.
    required this.sink,

    /// Custom date format.
    this.dateFormat = 'yyyy-MM-ddTHH:mm:ss.SSSZ',
  }) {
    logLevel = LogLevel.info;
  }

  //#endregion

  /// Custom date format.
  final String dateFormat;

  /// The String sink for this [StreamLogDestination].
  final StringSink sink;

  /// Output format pattern.
  String format =
      '[\$E \$L]:\n     Date: \$D\n     File: \$F\n     Function: \$f\n     '
      'Line: \$l\n     Metadata: {\$m}\n     Source: \$S\n     '
      'Message: \$M\n\n';

  /// The label to identify this [StreamLogDestination].
  final String label;

  //#region LogDestination

  /// Get or set the configured log level.
  @override
  LogLevel logLevel = LogLevel.info;

  /// Get or set the entire metadata storage as a dictionary.
  @override
  final Metadata metadata = Metadata();

  /// This method is called when a [LogDestination] must emit a log message.
  @override
  void log({
    /// The log level the message was logged at.
    required LogLevel level,

    /// The message to log.
    required String message,

    /// The source where the log message originated, for example the module.
    required String source,

    /// The metadata associated to this log message.
    Metadata? metadata,

    /// An optional stack trace associated with the log message.
    StackTrace? stackTrace,
  }) {
    final prettifiedMessage = _format(
      message,
      level: level,
      metadata: metadata ?? Metadata(),
      source: source,
      stackTrace: stackTrace ?? StackTrace.current,
    );

    sink.write(prettifiedMessage);
  }

  /// Gets the logging metadata for the given [metadataKey].
  @override
  MetadataValue? operator [](
    /// The key for the metadata item.
    String metadataKey,
  ) {
    return metadata[metadataKey];
  }

  /// Add, remove, or change the logging metadata.
  @override
  void operator []=(
    /// The key for the metadata item.
    String metadataKey,

    /// The value for the metadata item.
    MetadataValue value,
  ) {
    metadata[metadataKey] = value;
  }

  //#endregion

  //#region Private methods

  String _format(
    String message, {
    required LogLevel level,
    required Metadata metadata,
    required String source,
    required StackTrace stackTrace,
  }) {
    var text = '====== $label =======\n\n';
    final components = (r'$I' + format).split(r'$');

    for (final component in components) {
      if (component.trim().isEmpty) {
        text += component;
        continue;
      }

      final format = component[0];
      final remaining = component.substring(1);

      switch (format) {
        case 'E':
          text += level.emoji + remaining;

        case 'D':
          final formattedDate = DateFormat(dateFormat).format(DateTime.now());
          text += '$formattedDate$remaining';

        case 'I':
        case 'd':
        case 'z':
          text += remaining;

        case 'F':
          text += '${stackTrace.file}$remaining';

        case 'f':
          text += '${stackTrace.function}$remaining';

        case 'L':
          text += '${level.rawValue}$remaining';

        case 'l':
          text += '${stackTrace.line}$remaining';

        case 'M':
          text += '$message$remaining';

        case 'm':
          text += '${metadata.prettify()}$remaining';

        case 'S':
          text += '$source$remaining';

        default:
          text += component;
      }
    }

    return text;
  }

  //#endregion
}

/// {@template stdio_output_stream}
/// A custom implementation of [StringSink] that writes strings to
/// a specified output.
/// {@endtemplate}
@visibleForTesting
class StdioOutputStream implements StringSink {
  //#region Initializers

  /// {@macro stdio_output_stream}
  @visibleForTesting
  StdioOutputStream(this._sink);

  //#endregion

  /// The sink to write to.
  final io.IOSink _sink;

  /// The standard error output stream.
  static final StdioOutputStream stderr = StdioOutputStream(io.stderr);

  /// The standard output stream.
  static final StdioOutputStream stdout = StdioOutputStream(io.stdout);

  //#region StringSink

  /// Writes the string representation of [obj].
  ///
  /// Converts [obj] to a string using `object.toString()`.
  ///
  /// Notice that calling `sink.write(null)` will will write the `"null"`
  /// string.
  @override
  void write(Object? obj) {
    _sink.write('$obj');
  }

  /// Writes the elements of [objects] separated by [separator].
  ///
  /// Writes the string representation of every element of [objects],
  /// in iteration order, and writes [separator] between any two elements.
  @override
  void writeAll(Iterable<dynamic> objects, [String separator = '']) {
    _sink.writeAll(objects, separator);
  }

  /// Writes a string containing the character with code point [charCode].
  @override
  void writeCharCode(int charCode) {
    _sink.writeCharCode(charCode);
  }

  /// Writes the string representation of [obj] followed by a newline.
  ///
  /// Equivalent to `buffer.write(object)` followed by `buffer.write("\n")`.
  @override
  void writeln([Object? obj = '']) {
    _sink.writeln(obj);
  }

  //#endregion
}
