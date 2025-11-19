// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

/// {@template di_exception}
/// An abstract base class representing exceptions that occur during
/// dependency injection failures.
///
/// [DIException] is used to encapsulate errors that arise when the
/// application is unable to properly resolve or provide dependencies
/// associated with a specific experience or module. It holds a reference
/// to the [type], which identifies the feature or service where
/// the failure occurred. This base class can be extended to define more
/// specific DI-related exceptions for better error categorization and
/// debugging.
/// {@endtemplate}
sealed class DIException implements Exception {
  //#region Initializer

  /// {@macro di_exception}
  const DIException(this.type);

  //#endregion

  //#region Properties

  /// The type of the dependency.
  final Type type;

  //#endregion
}

/// {@template dependency_container_not_found_exception}
/// An exception thrown when the dependency injection container for a specific
/// experience type is not found.
///
/// [DependencyContainerNotFoundException] is used to indicate that the
/// application attempted to retrieve or interact with a dependency container
/// for a given [type], but no such container was registered or
/// available. This is typically a configuration or registration issue within
/// the dependency injection setup of the application, and should be addressed
/// by ensuring all experiences have their containers properly initialized.
/// {@endtemplate}
class DependencyContainerNotFoundException extends DIException {
  //#region Initializer

  /// {@macro dependency_container_not_found_exception}
  DependencyContainerNotFoundException(super.type);

  //#endregion

  //#region Overriden methods

  @override
  String toString() => 'No container found for experience $type';

  //#endregion
}

/// {@template dependency_not_found_exception}
/// Exception thrown when a dependency is not found in the container.
/// {@endtemplate}
class DependencyNotFoundException extends DIException {
  //#region Initializer

  /// {@macro dependency_not_found_exception}
  DependencyNotFoundException(super.type);

  //#endregion

  //#region Overriden methods

  @override
  String toString() => 'Dependency of type $type not found in container';

  //#endregion
}

/// {@template experience_dependency_exception}
/// An exception thrown when a required dependency for a specific experience
/// is not found in the dependency injection container.
///
/// [ExperienceDependencyException] is used to indicate that an experience of
/// type [type] attempted to resolve a dependency of type
/// [dependencyType], but no such dependency was available or registered
/// within the DI container. This typically points to a misconfiguration in
/// the DI setup for that experience.
/// {@endtemplate}
class ExperienceDependencyException extends DIException {
  //#region Initializer

  /// {@macro experience_dependency_exception}
  const ExperienceDependencyException(
    super.experienceType,
    this.dependencyType,
  );

  //#endregion

  //#region Properties

  /// The type of the missing dependency.
  final Type dependencyType;

  //#endregion

  //#region Overriden methods

  @override
  String toString() {
    return 'Missing dependency $dependencyType for experience $type';
  }

  //#endregion
}

/// {@template module_already_registered_exception}
/// An exception thrown when attempting to register a module that has already
/// been registered for a given experience type.
///
/// [ModuleAlreadyRegisteredException] is used to prevent duplicate module
/// registration within an experience lifecycle, ensuring each module is only
/// initialized once per experience.
/// {@endtemplate}
class ModuleAlreadyRegisteredException extends DIException {
  //#region Initializer

  /// {@macro module_already_registered_exception}
  ModuleAlreadyRegisteredException(super.type);

  //#endregion

  //#region Overriden methods

  @override
  String toString() => 'Module already registered $type';

  //#endregion
}

/// {@template module_not_registered_exception}
/// An exception thrown when a module of a specific type has not been
/// registered but is expected to be available.
///
/// [ModuleNotRegisteredException] is typically thrown when trying to access
/// or retrieve a module that has not been initialized or registered within
/// the experience container or module registry.
/// {@endtemplate}
class ModuleNotRegisteredException extends DIException {
  //#region Initializer

  /// {@macro module_not_registered_exception}
  ModuleNotRegisteredException(super.type);

  //#endregion

  //#region Overriden methods

  @override
  String toString() => 'No module registered $type';

  //#endregion
}
