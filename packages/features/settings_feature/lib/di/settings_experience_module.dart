import 'package:di/di.dart';

/// {@template settings_experience_dependency_key}
/// A dependency key for the settings experience.
/// {@endtemplate}
class SettingsExperienceDependencyKey extends DependencyKey<void> {
  //#region Initializer

  /// {@macro settings_experience_dependency_key}
  const SettingsExperienceDependencyKey();

  //#endregion
}

/// {@template settings_experience_configuration}
/// A configuration model for environment-specific experience settings in the
/// app.
///
/// The [SettingsExperienceConfiguration] class provides access to settings that
/// influence the user's experience within the application. These settings can
/// vary between environments (e.g., development, staging, production) and may
/// include API keys, feature flags, or access tokens required by integrated
/// services.
///
/// This configuration is typically loaded at runtime or during app
/// initialization and is injected wherever experience-specific parameters are
/// needed.
/// {@endtemplate}
class SettingsExperienceConfiguration {
  //#region Initializer

  /// {@macro settings_experience_configuration}
  const SettingsExperienceConfiguration();

  //#endregion

  //#region Properties

  //#endregion
}

/// {@template settings_experience_module}
/// A module that registers dependencies for the pets experience.
/// {@endtemplate}
class SettingsExperienceModule extends Module {
  //#region Initializer

  /// {@macro settings_experience_module}
  SettingsExperienceModule({required this.configuration});

  //#endregion

  //#region Properties

  /// A configuration model for environment-specific experience settings in the
  /// app.
  final SettingsExperienceConfiguration configuration;

  //#endregion

  //#region Module

  /// Registers dependencies in the container.
  @override
  void registerDependencies(DependencyContainer container) {}

  //#endregion
}
