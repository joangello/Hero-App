part of 'settings_bloc.dart';

/// {@template settings_state}
///
/// {@endtemplate}
class SettingsState extends Equatable {
  //#region Initializers

  /// {@macro settings_state}
  const SettingsState({
    required this.errorReason,
    required this.status,
    required this.themeMode,
  });

  /// {@macro settings_state}
  factory SettingsState.initial() {
    return const SettingsState(
      errorReason: '',
      status: DataLoadStatus.initial,
      themeMode: ThemeMode.system,
    );
  }

  //#endregion

  //#region Properties

  /// The reason of the failure.
  final String errorReason;

  /// The current loading status of the operation.
  final DataLoadStatus status;

  final ThemeMode themeMode;

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [errorReason, status, themeMode];

  //#endregion

  //#region Instance methods

  /// Returns a new [SettingsState] with updated values.
  SettingsState copyWith({
    String? errorReason,
    DataLoadStatus? status,
    ThemeMode? themeMode,
  }) {
    return SettingsState(
      errorReason: errorReason ?? this.errorReason,
      status: status ?? this.status,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  //#endregion
}
