// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../button/ds_button.dart';

/// {@template ds_text_button}
/// A customizable text button for the Kounty UI.
///
/// This button extends [StatelessWidget] and allows you to create a text button
/// with optional leading and trailing widgets, custom style,
///  and different sizes.
/// {@endtemplate}
class DSTextButton extends DSButton {
  //#region Initializer

  /// {@macro ds_text_button}
  const DSTextButton(this._label, {super.onPressed, super.key});

  //#endregion

  //#region Properties

  /// A string that describes the purpose of the button.
  final String _label;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onPressed, child: Text(_label));
  }

  //#endregion
}
