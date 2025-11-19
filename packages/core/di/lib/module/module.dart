// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import '../container/dependency_container.dart';

/// A module that registers dependencies required by an experience.
///
/// Each experience should have its own module that implements this class to
/// define its dependencies. The module is responsible for registering all
/// dependencies required by the experience.
///
/// Example:
/// ```dart
/// class AuthenticationModule extends Module {
///   @override
///   void registerDependencies(DependencyContainer container) {
///     container.registerLazySingleton<AuthenticationRepository>(
///       (container) => AuthenticationRepositoryImpl(
///         client: container.resolve<BonesClient>(),
///       ),
///     );
///   }
/// }
/// ```
// ignore: one_member_abstracts
abstract class Module {
  /// Registers dependencies in the container.
  ///
  /// This method is called when the module is registered with the experience
  /// registry.
  ///
  /// The [container] parameter provides methods to register dependencies:
  /// * [DependencyContainer.registerSingleton] for immediate singleton
  /// registration
  /// * [DependencyContainer.registerLazySingleton] for lazy singleton
  /// registration
  /// * [DependencyContainer.registerFactory] for factory registration
  void registerDependencies(DependencyContainer container);
}
