// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:equatable/equatable.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart' as parser;

/// {@template phone_number}
/// A class that represents a phone number, providing utilities for parsing,
/// formatting, and validating phone numbers.
///
/// The [PhoneNumber] class encapsulates a parsed phone number, offering
/// convenient access to the phone's country code, dial code, and formatted
/// national significant number (NSN). It also includes a method for validating
/// phone numbers based on length and pattern matching.
///
/// This class is intended for use in applications that require standardized
/// phone number handling, ensuring consistency across the app.
///
/// Example usage:
/// ```dart
/// final phoneNumber = PhoneNummber.parse("1234567890");
/// print(phoneNumber.countryCode); // Output: country code (e.g., "US")
/// print(phoneNumber.dialCode); // Output: dial code (e.g., "+1")
/// print(phoneNumber.formattedNumber); // Output: formatted number
/// print(phoneNumber.isValid()); // Output: true or false
/// ```
/// {@endtemplate}
class PhoneNumber extends Equatable {
  /// {@macro phone_number}
  const PhoneNumber._(this._phoneNumber);

  /// {@macro phone_number}
  factory PhoneNumber.parse(String stringNumber) {
    final phoneNumber = parser.PhoneNumber.parse(stringNumber);

    return PhoneNumber._(phoneNumber);
  }

  final parser.PhoneNumber _phoneNumber;

  //#region Computed Properties

  /// Returns the country code of the phone number (e.g., "US").
  String get countryCode => _phoneNumber.isoCode.name;

  /// Returns the dial code of the phone number (e.g., "+1").
  String get dialCode => _phoneNumber.countryCode;

  /// Returns the phone number formatted as a national significant number (NSN).
  String get formattedNumber => _phoneNumber.formatNsn();

  /// Returns the international version of phone number.
  String get international => _phoneNumber.international;

  //#endregion

  //#region Instance methods

  /// Validates a phone number by first checking its length then pattern
  /// matching.
  bool isValid() {
    return _phoneNumber.isValid();
  }

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [_phoneNumber];

  //#endregion
}
