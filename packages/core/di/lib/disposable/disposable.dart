// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

/// {@template disposable}
/// Interface for objects that need cleanup when disposed.
///
/// Implement this interface for any dependency that needs to perform cleanup
/// when it's no longer needed. The [dispose] method will be called when the
/// container is disposed.
///
/// Example:
/// ```dart
/// class Repository implements Disposable {
///   final StreamSubscription _subscription;
///
///   Repository(this._subscription);
///
///   @override
///   void dispose() {
///     _subscription.cancel();
///   }
/// }
/// ```
/// {@endtemplate}
// ignore: one_member_abstracts
abstract class Disposable {
  /// Performs cleanup when the object is disposed.
  ///
  /// This method should be implemented to clean up any resources held by the
  /// object, such as:
  /// * Canceling subscriptions
  /// * Closing connections
  /// * Releasing memory
  void dispose();
}
