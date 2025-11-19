// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import '../container/dependency_container.dart';
import '../dependency_key/dependency_key.dart';
import '../error/di_exception.dart';
import '../module/module.dart';

/// {@template registry}
/// A registry that manages experience modules and their containers.
///
/// The registry is responsible for:
/// * Registering experience modules
/// * Managing experience containers
/// * Validating experience dependencies
/// * Disposing of experience resources
///
/// Example:
/// ```dart
/// final registry = Registry();
///
/// // Register an experience module
/// registry.registerModule(AuthenticationModule());
///
/// // Get a container for an experience
/// final container = registry.container(AuthenticationExperienceId());
///
/// // Resolve a dependency
/// final repository = container.resolve<AuthenticationRepository>();
/// ```
/// {@endtemplate}
class Registry {
  //#region Static Properties

  static final Map<Type, Module> _modules = {};

  //#endregion

  //#region Private Properties

  final Map<Type, DependencyContainer> _containers = {};
  final Map<Type, Set<DependencyKey>> _dependencies = {};

  //#endregion

  //#region Instance methods

  /// Gets the container for an experience.
  ///
  /// Creates a new container if one doesn't exist for the experience.
  /// Throws [ModuleNotRegisteredException] if no module is registered for the
  /// experience.
  DependencyContainer container<T>(DependencyKey<T> dependencyKey) {
    if (!_modules.containsKey(dependencyKey.runtimeType)) {
      throw ModuleNotRegisteredException(T);
    }

    return _containers.putIfAbsent(dependencyKey.runtimeType, () {
      final container = DependencyContainer(
        dependenciesResolver: () {
          final keys = _dependencies[dependencyKey.runtimeType];

          if (keys != null && keys.isNotEmpty) {
            return keys.map((key) => this.container(key)).toList();
          }

          return [];
        },
      );

      _modules[dependencyKey.runtimeType]?.registerDependencies(container);
      return container;
    });
  }

  /// Disposes of all experience resources.
  ///
  /// Calls [dispose] on all containers and clears the registry.
  void dispose() {
    for (final container in _containers.values) {
      container.dispose();
    }

    _containers.clear();
    _modules.clear();
    _dependencies.clear();
  }

  /// Registers a dependency between experiences.
  ///
  /// Throws [ModuleNotRegisteredException] if either experience is not
  /// registered.
  void registerDependency<T, D>(DependencyKey<T> lhs, DependencyKey<D> rhs) {
    if (!_modules.containsKey(lhs.runtimeType)) {
      throw ModuleNotRegisteredException(T);
    }

    if (!_modules.containsKey(rhs.runtimeType)) {
      throw ModuleNotRegisteredException(D);
    }

    _dependencies.putIfAbsent(lhs.runtimeType, () => {}).add(rhs);
  }

  /// Registers a module for an experience.
  ///
  /// The module is used to register dependencies for the experience.
  /// Throws [ModuleAlreadyRegisteredException] if a module is already
  /// registered for the experience.
  void registerModule<T>(Module module) {
    if (_modules.containsKey(T)) {
      throw ModuleAlreadyRegisteredException(T);
    }

    _modules[T] = module;
  }

  /// Validates that all required dependencies are registered.
  ///
  /// Throws [ExperienceDependencyException] if any required dependencies are
  /// missing.
  void validateDependencies<T>(DependencyKey<T> dependencyKey) {
    final dependencies = _dependencies[dependencyKey.runtimeType];

    if (dependencies == null) return;

    for (final dependency in dependencies) {
      if (!_modules.containsKey(dependency.runtimeType)) {
        throw ExperienceDependencyException(T, dependency.runtimeType);
      }
    }
  }

  //#endregion

  //#region Static methods

  /// Checks whether a module or dependency associated with the given
  /// [DependencyKey] has already been registered.
  ///
  /// This method is useful for verifying the presence of a specific dependency
  /// type in the internal module registry before attempting to access it.
  static bool isRegistered<T>(DependencyKey<T> key) {
    return _modules.containsKey(key.runtimeType);
  }

  //#endregion
}
