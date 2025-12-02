/// {@template pet_api_exception}
/// A base class for all pet-related exceptions.
///
/// [HeroApiException] is a sealed class that implements [Exception] and serves
/// as the base class for all exceptions related to the pet errors. It captures
/// the underlying error and the stack trace to provide detailed information
/// about the failure.
/// {@endtemplate}
sealed class HeroApiException implements Exception {
  /// {@macro pet_api_exception}
  const HeroApiException(this.error, this.stackTrace);

  //#endregion

  /// The underlying error that occurred.
  final Object error;

  /// The relevant stack trace.
  final StackTrace stackTrace;

  /// A string representation of this object.
  @override
  String toString() => error.toString();

  //#endregion
}

/// {@template retrieve_characters_exception}
/// Exception thrown during the pet retrieval process.
///
/// This exception is used to handle errors specific to retrieving the list
/// of pets of the current user, such as network failures, authorization
/// issues, or unexpected server responses.
/// {@endtemplate}
class RetrieveCharactersException extends HeroApiException {
  /// {@macro retrieve_characters_exception}
  const RetrieveCharactersException(super.error, super.stackTrace);

  //#endregion
}

/// {@template search_character_exception}
/// Exception thrown during the pet details retrieval process.
///
/// This exception is used to handle errors specific to the pet detail retrieval
/// process, such as network failures, authorization issues, or unexpected
/// server responses.
/// {@endtemplate}
class SearchCharacterException extends HeroApiException {
  /// {@macro search_character_exception}
  const SearchCharacterException(super.error, super.stackTrace);

  //#endregion
}

/// {@template show_character_exception}
/// Exception thrown during the pet details retrieval process.
///
/// This exception is used to handle errors specific to the pet detail retrieval
/// process, such as network failures, authorization issues, or unexpected
/// server responses.
/// {@endtemplate}
class ShowCharacterException extends HeroApiException {
  /// {@macro show_character_exception}
  const ShowCharacterException(super.error, super.stackTrace);

  //#endregion
}
