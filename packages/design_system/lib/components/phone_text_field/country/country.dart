// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:convert';

import 'country.resource.dart';

/// {@template country}
/// A model representing a country with its ISO code, dial code, and name.
///
/// The [Country] class is typically used in contexts where phone number input,
/// international dialing, or country-specific selection is required.
///
/// It provides built-in JSON parsing and implements [Comparable] to allow
/// natural sorting by name, then code, and finally dial code.
/// {@endtemplate}
class Country implements Comparable {
  //#region Initializers

  /// {@macro country}
  const Country({
    required this.code,
    required this.dialCode,
    required this.name,
  });

  /// Creates a new instance of [Country] from a JSON map.
  ///
  /// This factory parses the following structure:
  ///
  /// ```json
  /// {
  ///   "code": "US",
  ///   "dial_code": "+1",
  ///   "name": "United States"
  /// }
  /// ```
  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      code: json['code'] as String,
      dialCode: json['dial_code'] as String,
      name: json['name'] as String,
    );
  }

  //#endregion

  /// The ISO 3166-1 alpha-2 code of the country (e.g., "US").
  final String code;

  /// The international dialing code of the country (e.g., "+1").
  final String dialCode;

  /// The full name of the country (e.g., "United States").
  final String name;

  //#region Static methods

  /// Returns the full list of [Country] instances from a JSON string.
  ///
  /// The optional [data] parameter allows overriding the default country list
  /// (typically provided via the `countriesJson` constant).
  ///
  /// If decoding fails, an empty list is returned.
  static List<Country> all({String data = countriesJson}) {
    try {
      final jsonObject = jsonDecode(data) as List;
      return jsonObject
          .map((e) => Country.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (error) {
      return [];
    }
  }

  //#endregion

  @override
  // ignore: type_annotate_public_apis
  int compareTo(other) {
    if (other is Country) {
      final nameComparison = name.compareTo(other.name);
      if (nameComparison != 0) {
        return nameComparison;
      }

      final codeComparison = code.compareTo(other.code);
      if (codeComparison != 0) {
        return codeComparison;
      }

      return dialCode.compareTo(other.dialCode);
    }

    throw ArgumentError('Comparison only supported with other Country objects');
  }
}
