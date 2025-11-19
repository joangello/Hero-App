// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:intl/intl.dart';

/// Extension on [num] providing additional functionality related
/// to conversions.
extension NumX on num {
  /// Formats the number into a compact currency representation.
  ///
  /// The [toCompactCurrencyFormat] method converts the numeric value into
  /// a compact currency format, such as `$1.2K`, `$3.5M`, or `$1.5B`,
  /// making it more readable for large numbers. The method uses the
  /// [NumberFormat.compactCurrency] utility from the `intl` package.
  String toCompactCurrencyFormat({
    /// The locale to be used for formatting.
    String locale = 'en_US',

    /// The currency symbol to use.
    String symbol = r'$',

    /// The number of decimal places to
    /// include in the formatted value. Defaults to `0`
    int decimalDigits = 0,
  }) {
    return NumberFormat.compactCurrency(
      locale: locale,
      symbol: r'$',
      decimalDigits: decimalDigits,
    ).format(this);
  }

  /// Formats this [num] as currency according to the specified locale.
  ///
  /// The [locale] parameter defines the formatting locale. By default, it uses
  /// 'en_US'. The method returns a string representation of the number
  /// formatted as currency, using the given locale, along with the currency
  /// symbol and the specified number of decimal digits.
  ///
  /// Example:
  /// ```dart
  /// final amount = 1234.56;
  /// final formattedAmount = amount.formatCurrency(); // Returns '$1,234'
  /// ```
  String toCurrencyFormat({
    /// The locale to be used for formatting.
    String locale = 'en_US',

    /// The currency symbol to use.
    String symbol = r'$',

    /// The number of decimal places to
    /// include in the formatted value. Defaults to `0`
    int decimalDigits = 0,
  }) {
    return NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    ).format(this);
  }
}
