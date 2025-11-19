// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import '../error/di_exception.dart';
import '../registry/registry.dart';

/// {@template dependency_key}
/// A sealed class that represents an dependency key.
///
/// The experience ID is used to:
/// * Identify an experience
/// * Validate experience dependencies
/// * Manage experience containers
///
/// Example:
/// ```dart
/// sealed class TestDependencyKey extends DependencyKey<Experience> {
///   const AuthenticationExperienceId();
/// }
/// ```
/// {@endtemplate}
class DependencyKey<T> {
  //#region Initializer

  /// {@macro dependency_key}
  const DependencyKey();

  //#endregion

  //#region Properties

  /// The type this ID represents.
  Type get type => T;

  /// The name of the experience.
  String get name => type.toString();

  /// A description of the experience.
  String get description => '';

  /// The version of the key.
  String get version => '1.0.0';

  //#endregion

  //#region Computed Properties

  /// Dependencies required by this experience.
  List<DependencyKey> get dependencies => const [];

  //#endregion

  //#region Instance methods

  /// Validates that all dependencies are registered.
  ///
  /// Throws [ExperienceDependencyException] if any dependency is not
  /// registered.
  void validate() {
    for (final dependency in dependencies) {
      if (!Registry.isRegistered(dependency)) {
        throw ExperienceDependencyException(this.type, dependency.type);
      }
    }
  }

  /// Validates that all required dependencies are registered.
  ///
  /// Throws [ExperienceDependencyException] if any required dependencies are
  /// missing.
  void validateDependencies(Registry registry) {
    registry.validateDependencies(this);
  }

  //#endregion

  //#region Overriden methods

  @override
  String toString() => type.toString();

  //#endregion
}
