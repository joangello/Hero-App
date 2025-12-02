// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:di/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di/settings_experience_module.dart';

/// Provides convenient access to dependency resolution from a [BuildContext].
///
/// This extension adds a method to [BuildContext] that allows you to retrieve
/// dependencies from a scoped [DependencyContainer] associated with the
/// [SettingsExperienceDependencyKey]. It simplifies dependency lookups
/// within widgets and business logic by leveraging the context-aware registry.
///
/// ### Example:
/// ```dart
/// final repository = context.resolve<PetsRepository>();
/// ```
extension BuildContextContainer on BuildContext {
  /// Returns the instance of type [T] registered in the container associated
  /// with [SettingsExperienceDependencyKey].
  ///
  /// Throws an exception if the dependency cannot be resolved.
  T resolve<T>() {
    return read<Registry>()
        .container(const SettingsExperienceDependencyKey())
        .resolve();
  }
}
