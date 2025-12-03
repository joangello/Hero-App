import 'package:intl/intl.dart';

import '../../utility.dart';

/// Extension on [String] providing additional functionality related to
/// formatting and parsing.
extension StringX on String {
  /// An extension method on [String] to format a phone number string into a
  /// standardized format.
  String parseToPhoneFormat() {
    final phoneNumber = PhoneNumber.parse(this);

    return phoneNumber.formattedNumber;
  }

  /// Return a date representing [String] formatted according to our locale
  /// and the given format.
  DateTime toDate([String format = 'yyyy-MM-dd']) {
    return DateFormat(format).parse(this);
  }

  /// Return a date representing [String] formatted according to our locale
  /// and the ISO 806 specification.
  DateTime toISO806() {
    return DateTime.parse(this).toLocal();
  }

  /// Returns a version of the string where the first character is uppercase
  /// and the remaining characters are lowercase.
  String toCapitalized() {
    return length > 0
        ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}'
        : '';
  }
}
