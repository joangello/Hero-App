// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import '../disposable/disposable.dart';
import '../error/di_exception.dart';

/// {@template dependency_container}
/// A container that manages dependency registration and resolution.
///
/// The container is responsible for:
/// * Registering dependencies
/// * Resolving dependencies
/// * Managing the lifecycle of dependencies
///
/// Example:
/// ```dart
/// final container = Container();
///
/// // Register a singleton
/// container.registerSingleton<Logger>(Logger());
///
/// // Register a lazy singleton
/// container.registerLazySingleton<Repository>(
///   (container) => RepositoryImpl(container.resolve<Logger>()),
/// );
///
/// // Resolve a dependency
/// final logger = container.resolve<Logger>();
/// ```
/// {@endtemplate}
class DependencyContainer {
  //#region Initializer

  /// {@macro dependency_container}
  DependencyContainer({required this.dependenciesResolver});

  //#endregion

  /// A callback that returns the list of dependent containers. These are
  /// other containers that this container can delegate resolution to
  /// if a dependency is not found locally.
  final List<DependencyContainer> Function() dependenciesResolver;

  //#region Private Properties

  bool _hasResolvedDependencies = false;
  List<DependencyContainer> _containerDependencies = [];
  final Map<Type, _Dependency<dynamic>> _dependencies = {};

  //#endregion

  //#region Instance methods

  /// Registers a singleton instance.
  ///
  /// The instance is created immediately and stored in the container.
  /// The same instance will be returned every time the dependency is resolved.
  void registerSingleton<T>(T instance) {
    _dependencies[T] = _Dependency<T>(
      factory: () => instance,
      isSingleton: true,
    );
  }

  /// Registers a lazy singleton.
  ///
  /// The instance is created when first resolved and then stored in the
  /// container. The same instance will be returned every time the dependency
  /// is resolved.
  void registerLazySingleton<T>(T Function(DependencyContainer) factory) {
    _dependencies[T] = _Dependency<T>(
      factory: () => factory(this),
      isSingleton: true,
      isLazy: true,
    );
  }

  /// Registers a factory.
  ///
  /// A new instance is created every time the dependency is resolved.
  void registerFactory<T>(T Function(DependencyContainer) factory) {
    _dependencies[T] = _Dependency<T>(
      factory: () => factory(this),
      isSingleton: false,
      isLazy: true,
    );
  }

  /// Resolves a dependency.
  ///
  /// Returns the registered instance for the given type.
  /// Throws [DependencyNotFoundException] if the dependency is not registered.
  T resolve<T>() {
    final dependency = _dependencies[T] as _Dependency<T>?;
    if (dependency == null) {
      if (!_hasResolvedDependencies) {
        _containerDependencies = dependenciesResolver();
        _hasResolvedDependencies = true;
      }

      if (_containerDependencies.isNotEmpty) {
        for (final dependencyContainer in _containerDependencies) {
          try {
            return dependencyContainer.resolve<T>();
          } catch (_) {
            continue;
          }
        }
      }

      throw DependencyNotFoundException(T);
    }

    if (dependency.isSingleton && dependency.instance != null) {
      return dependency.instance!;
    }

    final instance = dependency.factory();
    if (dependency.isSingleton) {
      dependency.instance = instance;
    }

    return instance;
  }

  /// Disposes all registered dependencies.
  ///
  /// Calls [dispose] on any dependency that implements [Disposable].
  void dispose() {
    for (final dependency in _dependencies.values) {
      if (dependency.instance is Disposable) {
        (dependency.instance as Disposable).dispose();
      }
    }
    _dependencies.clear();
  }

  //#endregion
}

/// Internal class that represents a registered dependency.
class _Dependency<T> {
  //#region Initializer

  _Dependency({
    required this.factory,
    required this.isSingleton,
    this.isLazy = false,
    this.instance,
  });

  //#endregion

  //#region Properties

  final T Function() factory;
  final bool isSingleton;
  final bool isLazy;
  T? instance;

  //#endregion
}
