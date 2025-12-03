import 'package:design_system/design_system.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utility/utility.dart';

import '../../../domain/repository/theme_repository/theme_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

/// {@template setting_option}

/// {@endtemplate}
enum SettingOption {
  themeMode,
  addresses;

  ///#region Computed Properties

  DSSvgIconData get icon {
    return switch (this) {
      SettingOption.addresses => DSIcons.back,
      SettingOption.themeMode => DSIcons.back,
    };
  }

  String get screenName {
    return switch (this) {
      SettingOption.addresses => '',
      SettingOption.themeMode => '',
    };
  }

  //#endregion

  ///#region Instance methods

  /// Returns The localized label for the tab.
  String localized(BuildContext context) {
    return switch (this) {
      SettingOption.addresses => 'Direcciones',
      SettingOption.themeMode => 'Light/Dark mode',
    };
  }

  //#endregion
}

/// {@template settings_bloc}

/// {@endtemplate}
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  //#region Initializer

  /// {@macro settings_bloc}
  SettingsBloc({required ThemeRepository themeRepository})
    : _themeRepository = themeRepository,
      super(SettingsState.initial()) {
    on<SettingsSubscribeToThemeModeUpdatesEvent>(
      _handleSettingsSubscribeToThemeModeUpdatesEvent,
    );
    on<SettingsThemeModeChangedEvent>(_handleSettingsThemeModeChangedEvent);
  }

  //#endregion

  /// Repository responsible for reading and persisting the current
  /// application [ThemeMode].
  final ThemeRepository _themeRepository;

  //#region Properties

  //#endregion

  //#region Private methods

  Future<void> _handleSettingsSubscribeToThemeModeUpdatesEvent(
    SettingsSubscribeToThemeModeUpdatesEvent event,
    Emitter<SettingsState> emit,
  ) async {
    await emit.forEach(
      _themeRepository.stream,
      onData: (themeMode) {
        return state.copyWith(themeMode: themeMode);
      },
    );
  }

  Future<void> _handleSettingsThemeModeChangedEvent(
    SettingsThemeModeChangedEvent event,
    Emitter<SettingsState> emit,
  ) async {
    await _themeRepository.update(event.theme);
  }

  //#endregion
}
