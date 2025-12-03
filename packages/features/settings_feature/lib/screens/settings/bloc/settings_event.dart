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

/// {@template settings_subscribe_to_theme_mode_updates_event}
/// Event that requests subscribing to theme mode changes
/// (for example, light/dark) in the app settings.
///
/// When this event is dispatched, the `SettingsBloc` (or the class
/// responsible for handling it) should start listening for theme mode
/// updates and emit new states whenever that value changes.
/// {@endtemplate}
class SettingsSubscribeToThemeModeUpdatesEvent extends SettingsEvent {
  //#region Initializer

  /// {@macro settings_subscribe_to_theme_mode_updates_event}
  const SettingsSubscribeToThemeModeUpdatesEvent();

  //#endregion
}

/// {@template settings_theme_mode_changed_event}
/// Event fired when the app's theme mode setting changes.
///
/// This is typically dispatched when:
/// - the user selects a different theme mode in the settings UI, or
/// - an external source updates the stored theme preference.
///
/// Handlers should react by updating the `SettingsState` with
/// the new `ThemeMode` value.
/// {@endtemplate}
class SettingsThemeModeChangedEvent extends SettingsEvent {
  //#region Initializers

  /// {@macro settings_theme_mode_changed_event}
  const SettingsThemeModeChangedEvent(this.theme);

  //#endregion

  /// The current theme mode selected by the user.
  final ThemeMode theme;

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [theme];
}
