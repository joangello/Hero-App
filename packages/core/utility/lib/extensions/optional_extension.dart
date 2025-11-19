// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

/// An extension on nullable types allowing for safe unwrapping with
/// error handling.
extension Optional<T> on T? {
  /// Applies a transformation function to a nullable object if it is not null.
  ///
  /// This method is useful for conditionally transforming a value of type [T]
  /// into a value of type `E`, only if the current object is not null. If the
  /// object is `null`, the method returns `null` instead of applying the
  /// transformation.
  E? map<E>(E Function(T) transform) {
    return this != null ? transform(this as T) : null;
  }

  /// Unwraps the optional value or returns a default value if the
  /// optional is `null`.
  T unwrap({
    /// The default value to return if the optional is `null`.
    required T or,
  }) {
    return this ?? or;
  }

  /// Unwraps the optional value or throws an error if the value is null.
  T unwrapOrThrow(Exception error) {
    if (this == null) throw error;

    return this!;
  }
}
