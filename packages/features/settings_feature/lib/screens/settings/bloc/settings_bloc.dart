import 'package:design_system/design_system.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utility/utility.dart';

part 'settings_event.dart';
part 'settings_state.dart';

/// {@template setting_option}

/// {@endtemplate}
enum SettingOption {
  addresses,
  paymentMethods;

  ///#region Computed Properties

  DSSvgIconData get icon {
    return switch (this) {
      SettingOption.addresses => DSIcons.back,
      SettingOption.paymentMethods => DSIcons.back,
    };
  }

  String get screenName {
    return switch (this) {
      SettingOption.addresses => '',
      SettingOption.paymentMethods => '',
    };
  }

  //#endregion

  ///#region Instance methods

  /// Returns The localized label for the tab.
  String localized(BuildContext context) {
    return switch (this) {
      SettingOption.addresses => 'Direcciones',
      SettingOption.paymentMethods => 'Metodos de pago',
    };
  }

  //#endregion
}

/// {@template settings_bloc}

/// {@endtemplate}
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  //#region Initializer

  /// {@macro settings_bloc}
  SettingsBloc() : super(SettingsState.initial());

  //#endregion

  //#region Properties

  //#endregion

  //#region Private methods

  //#endregion
}
