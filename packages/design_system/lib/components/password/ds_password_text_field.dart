// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../icons/ds_icons.dart';
import '../../l10n/l10n.dart';
import '../text_field/ds_text_field.dart';
import '../svg_icon/ds_svg_icon.dart';

/// {@template ds_password_text_field}
/// A customizable [DSPasswordTextField] widget for securely entering
/// passwords.
///
/// [DSPasswordTextField] provides a text input field specifically designed
/// for password entry. It supports features like error text display, change
/// detection, submission handling, and custom keyboard action buttons.
/// This widget is typically used in authentication forms or any scenario
/// where a password input field is required.
///
/// ## Example
/// ```dart
/// PasswordTextField(
///   errorText: 'Password is too short',
///   onChanged: (value) => print('Password changed: $value'),
///   onSubmitted: (value) => print('Password submitted: $value'),
///   textInputAction: TextInputAction.done,
/// )
/// ```
/// {@endtemplate}
class DSPasswordTextField extends StatefulWidget {
  //#region Initializer

  /// {@macro ds_password_text_field}
  const DSPasswordTextField({
    this.errorText,
    this.helperText,
    this.hintText,
    this.labelText,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction,
    super.key,
  });

  //#endregion

  /// Error text that appears below the [DSPasswordTextField].
  final String? errorText;

  /// Text that appears below the [DSPasswordTextField].
  final String? helperText;

  /// Text that suggests what sort of input the field accepts.
  final String? hintText;

  /// Optional text that describes the input field.
  final String? labelText;

  /// Called when the user initiates a change to the TextField's
  /// value: when they have inserted or deleted text.
  final ValueChanged<String>? onChanged;

  /// Called when the textfield has been submmited.
  final ValueChanged<String>? onSubmitted;

  /// The type of action button to use for the keyboard.
  final TextInputAction? textInputAction;

  //#region Overriden methods

  @override
  State createState() => _PasswordTextfieldState();

  //#endregion
}

class _PasswordTextfieldState extends State<DSPasswordTextField> {
  //#region Private Properties

  var _obscureText = true;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return DSTextField(
      obscureText: _obscureText,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      textInputAction: widget.textInputAction,
      inputDecoration: InputDecoration(
        errorText: widget.errorText,
        helperText: widget.helperText,
        hintText: widget.hintText ?? context.l10n.password,
        labelText: widget.labelText ?? context.l10n.password,
        suffix: FocusScope(
          canRequestFocus: false,
          child: InkWell(
            onTap: () => setState(() => _obscureText = !_obscureText),
            child: _obscureText
                ? DSSvgIcon(DSIcons.eye)
                : DSSvgIcon(DSIcons.eyeSlash),
          ),
        ),
      ),
    );
  }

  //#endregion
}
