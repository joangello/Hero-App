// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:utility/utility.dart';

import '../../extensions/extensions.dart';
import '../../l10n/l10n.dart';
import '../text_field/ds_text_field.dart';
import 'components/country_search_view.dart';
import 'country/country.dart';

/// {@template ds_phone_text_field}
/// A customizable phone number input field with country selection.
///
/// The [DSPhoneTextField] widget is a user-friendly phone number input
/// field that supports country selection, formatted input, and custom styling.
///
/// ### Example Usage:
/// ```dart
/// DSPhoneTextField(
///   initialValue: '+1 555-555-5555',
///   onChanged: (value) {
///     print('Phone number changed: $value');
///   },
///   inputDecoration: InputDecoration(
///     labelText: 'Phone Number',
///     hintText: 'Enter your phone number',
///   ),
/// )
/// ```
/// {@endtemplate}
class DSPhoneTextField extends StatefulWidget {
  //#region Initializer

  /// {@macro ds_phone_text_field}
  const DSPhoneTextField({
    this.autofocus = false,
    this.enabled = true,
    this.errorText,
    this.focusNode,
    this.helperText,
    this.hintText,
    this.initialValue,
    this.labelText,
    this.onChanged,
    this.onEditingComplete,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
    super.key,
  });

  /// Whether the [DSPhoneTextField] should auto focus
  final bool autofocus;

  /// Whether the [DSPhoneTextField] should be enabled
  final bool enabled;

  /// Optional error text displayed below the dropdown.
  final String? errorText;

  /// Defines the keyboard focus for this [DSPhoneTextField]
  final FocusNode? focusNode;

  /// Optional helper text displayed below the dropdown.
  final String? helperText;

  /// Optional placeholder text displayed when no value is selected.
  final String? hintText;

  /// The initial value of this [DSPhoneTextField]
  final String? initialValue;

  /// The label text displayed above the dropdown.
  final String? labelText;

  /// Called when the user initiates a change to the phone TextField's
  /// value when they have inserted or deleted text.
  final ValueChanged<String>? onChanged;

  /// Called when the editing has been completed.
  final VoidCallback? onEditingComplete;

  /// Called when the phone textfield has been submmited.
  final ValueChanged<String>? onSubmitted;

  /// Called for each distinct tap.
  final VoidCallback? onTap;

  /// Whether the text can be changed.
  final bool readOnly;

  //#region Overriden methods

  @override
  State createState() => _DSPhoneTextFieldState();

  //#endregion
}

class _DSPhoneTextFieldState extends State<DSPhoneTextField> {
  //#region Private Properties

  PhoneNumber? _phoneNumber;

  //#endregion

  //#region Lazy Properties

  late Country _country;
  late List<Country> _countries;

  //#endregion

  //#region Computed Properties

  /// Returns whether the [DSTextField] has an error.
  bool get _hasError => widget.errorText != null;

  /// A text to show below the [DSPhoneTextField].
  String? get _helperText {
    if (widget.errorText != null && widget.errorText!.isNotEmpty) {
      return widget.errorText;
    }

    if (widget.helperText != null && widget.helperText!.isNotEmpty) {
      return widget.helperText;
    }

    return null;
  }

  //#endregion

  //#region Computed Properties

  /// Retuns the input formatters allowed for the textield.
  List<TextInputFormatter> get _inputFormatters => [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(10),
  ];

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.theme.spacingTheme.md,
          children: [
            Flexible(
              flex: 2,
              child: _DialCodeTextField(
                country: _country,
                hasError: widget.errorText != null,
                readOnly: widget.readOnly,
                onValueChanged: (country) {
                  setState(() => _country = country ?? _country);
                },
              ),
            ),
            Flexible(
              flex: 4,
              child: DSTextField(
                autofocus: widget.autofocus,
                enabled: widget.enabled,
                initialValue: _phoneNumber?.formattedNumber,
                focusNode: widget.focusNode,
                inputFormatters: _inputFormatters,
                keyboardType: TextInputType.number,
                onChanged: _onTextChanged,
                onEditingComplete: widget.onEditingComplete,
                onSubmitted: widget.onSubmitted,
                onTap: widget.onTap,
                readOnly: widget.readOnly,
                inputDecoration: InputDecoration(
                  errorText: _hasError ? '' : null,
                  labelText: widget.labelText,
                  hintText: widget.hintText,
                ),
              ),
            ),
          ],
        ),
        if (_helperText != null) _buildHelperText(context),
      ],
    );
  }

  @override
  void didUpdateWidget(covariant DSPhoneTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialValue != widget.initialValue) {
      _didUpdate();
    }
  }

  @override
  void initState() {
    super.initState();

    _countries = Country.all();
    _country = _countries.first;

    _didUpdate();
  }

  //#endregion

  //#region Private methods

  Widget _buildHelperText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: context.theme.spacingTheme.xs,
        top: context.theme.spacingTheme.x(1.5),
      ),
      child: Text(
        _helperText!,
        textAlign: TextAlign.left,
        style: context.theme.textTheme.labelSmall?.copyWith(
          color: _hasError
              ? context.theme.colorScheme.error
              : context.theme.dsColorScheme.primaryTextColor,
        ),
      ),
    );
  }

  void _didUpdate() {
    setState(() {
      if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
        _phoneNumber = PhoneNumber.parse(
          widget.initialValue ?? _country.dialCode,
        );

        _country = _countries.firstWhere(
          (country) => country.dialCode == _phoneNumber?.dialCode,
          orElse: () => _country,
        );
      }
    });
  }

  void _onTextChanged(String value) {
    setState(() {
      final fullNumber = '${_country.dialCode}$value';
      _phoneNumber = PhoneNumber.parse(fullNumber);

      widget.onChanged?.call(_phoneNumber!.international);
    });
  }

  //#endregion
}

class _DialCodeTextField extends StatelessWidget {
  //#region Initializer

  const _DialCodeTextField({
    required this.country,
    required this.hasError,
    required this.onValueChanged,
    required this.readOnly,
  });

  //#endregion

  final Country country;
  final bool hasError;
  final ValueChanged<Country?>? onValueChanged;
  final bool readOnly;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      onTapInside: readOnly
          ? null
          : (_) {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                useSafeArea: true,
                builder: (context) {
                  return CountrySearchView(onValueChanged: onValueChanged);
                },
              );
            },
      child: DSTextField(
        initialValue: country.dialCode,
        readOnly: true,
        inputDecoration: InputDecoration(
          errorText: hasError ? '' : null,
          hintText: context.l10n.country,
          prefix: Image.asset(
            'assets/flags/${country.code.toLowerCase()}.png',
            package: 'design_system',
            height: context.theme.sizeTheme.lg,
            width: context.theme.sizeTheme.lg,
          ),
        ),
      ),
    );
  }

  //#endregion
}
