part of 'settings_bloc.dart';

/// {@template settings_event}

/// {@endtemplate}
sealed class SettingsEvent extends Equatable {
  //#region Initializer

  /// {@macro settings_event}
  const SettingsEvent();

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [];

  //#endregion
}
