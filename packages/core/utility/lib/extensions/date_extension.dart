// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:intl/intl.dart';

/// Represents individual components of a [DateTime] object that can be
/// manipulated.
///
/// The [DateComponent] enum is typically used to indicate which part(s) of a
/// [DateTime] value should be modified, such as when adding or subtracting
/// time.
enum DateComponent {
  /// Represents the year component of a [DateTime].
  year,

  /// Represents the month component of a [DateTime].
  month,

  /// Represents the day component of a [DateTime].
  day,

  /// Represents the hour component of a [DateTime].
  hour,

  /// Represents the minute component of a [DateTime].
  minute,

  /// Represents the second component of a [DateTime].
  second,
}

/// Extension on [DateTime] providing additional functionality related to
/// formatting and parsing.
extension DateTimeX on DateTime {
  /// Returns a new [DateTime] instance representing the end of the given day.
  ///
  /// This function creates a [DateTime] object set to `23:59:59.999`
  /// of the same day as the current [DateTime], preserving its year, month, and
  /// day.
  ///
  /// ```dart
  /// final now = DateTime.now();
  /// final end = endOfDay(now);
  /// print(end); // Output: YYYY-MM-DD 23:59:59
  /// ```
  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59);
  }

  /// Returns a new [DateTime] representing the last moment of the current
  /// month.
  ///
  /// This is calculated by taking the first moment of the next month and
  /// subtracting one microsecond to get the last possible moment of the
  /// current month.
  DateTime get endOfMonth {
    final nextMonth = month < 12
        ? DateTime(year, month + 1)
        : DateTime(year + 1);

    return nextMonth.subtract(const Duration(microseconds: 1));
  }

  /// Returns a new [DateTime] representing the start of the month for this
  /// instance.
  ///
  /// The returned date is set to the **first day** of the month at
  /// **00:00:00** (midnight), preserving the year and month of the original
  /// [DateTime].
  ///
  /// ### Example:
  /// ```dart
  /// final now = DateTime(2025, 5, 17, 14, 30);
  /// final start = now.startOfMonth; // → DateTime(2025, 5, 1, 0, 0, 0)
  /// ```
  DateTime get startOfMonth {
    return DateTime(year, month);
  }

  /// Returns a new [DateTime] by adding a specific [value] to one or more
  /// [DateComponent]s.
  ///
  /// This method allows flexible, chainable addition of time units
  /// (e.g., years, months, days, etc.) to a given [DateTime] instance. The
  /// [value] is applied to **each** of the provided [components] in order.
  ///
  /// ### Example
  /// ```dart
  /// final now = DateTime.now();
  /// final updated = now.byAdding(1, components: [DateComponent.year]);
  /// ```
  ///
  /// In the example above, `1 year` is added to the current date.
  DateTime byAdding(int value, {required List<DateComponent> components}) {
    var date = this;

    for (final component in components) {
      date = switch (component) {
        DateComponent.year => DateTime(
          date.year + value,
          date.month,
          date.day,
          date.hour,
          date.minute,
          date.second,
        ),
        DateComponent.month => DateTime(
          date.year,
          date.month + value,
          date.day,
          date.hour,
          date.minute,
          date.second,
        ),
        DateComponent.day => DateTime(
          date.year,
          date.month,
          date.day + value,
          date.hour,
          date.minute,
          date.second,
        ),
        DateComponent.hour => DateTime(
          date.year,
          date.month,
          date.day,
          date.hour + value,
          date.minute,
          date.second,
        ),
        DateComponent.minute => DateTime(
          date.year,
          date.month,
          date.day,
          date.hour,
          date.minute + value,
          date.second,
        ),
        DateComponent.second => DateTime(
          date.year,
          date.month,
          date.day,
          date.hour,
          date.minute + value,
          date.second,
        ),
      };
    }

    return date;
  }

  /// Return a string representing this [DateTime] formatted according
  /// to our locale and the given format.
  String format([String format = 'MM-dd-yy']) {
    return DateFormat(format).format(this);
  }

  /// Converts the current [DateTime] instance into an ISO 8601 formatted string
  String toIso8601() {
    return format("yyyy-MM-dd'T'HH:mm:ss'Z'");
  }
}
