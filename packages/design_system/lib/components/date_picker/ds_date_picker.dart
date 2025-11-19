// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../design_system.dart';

/// {@template ds_date_picker}

/// {@endtemplate}
class DSDatePicker extends StatefulWidget {
  ///#region Initializer

  /// {@macro ds_date_picker}
  const DSDatePicker({
    this.dateFormat = 'dd MMM yyyy',
    this.enabled = true,
    this.firstDate,
    this.initialDate,
    this.inputDecoration = const InputDecoration(),
    this.lastDate,
    this.onChanged,
    super.key,
  });

  ///#endregion

  /// Whether the [DSDatePicker] should be enabled
  final bool enabled;

  /// The format used to parse the selected date
  final String dateFormat;

  /// The decoration to show around the birthdate picker
  final InputDecoration? inputDecoration;

  /// The minimun date
  final DateTime? firstDate;

  /// The initial value of this [DSDatePicker]
  final DateTime? initialDate;

  /// The maximun date
  final DateTime? lastDate;

  /// Called when the user initiates a selection to the Datepicker
  /// value: when they have selected or deleted a date.
  final ValueChanged<DateTime?>? onChanged;

  ///#region Overriden methods

  @override
  State createState() => _DSDatePickerState();

  ///#endregion
}

class _DSDatePickerState extends State<DSDatePicker> {
  ///#region Properties

  final _focusNode = FocusNode();
  DateTime? _selectedDate;

  ///#endregion

  ///#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final initialValue = _selectedDate != null
        ? DateFormat(widget.dateFormat).format(_selectedDate!)
        : '';

    return FocusableActionDetector(
      onFocusChange: (hasFocus) {
        hasFocus ? _focusNode.requestFocus() : _focusNode.unfocus();
      },
      child: DSTextField(
        enabled: widget.enabled,
        focusNode: _focusNode,
        initialValue: initialValue,
        onTap: _showDatePicker,
        readOnly: true,
        inputDecoration: widget.inputDecoration?.copyWith(
          prefix: InkWell(
            onTap: _showDatePicker,
            child: const Icon(Icons.edit_calendar),
          ),
        ),
        onClear: () {
          _selectedDate = null;
          widget.onChanged?.call(_selectedDate);
        },
      ),
    );
  }

  @override
  void initState() {
    _selectedDate = widget.initialDate;

    super.initState();
  }

  ///#endregion

  //#region Private methods

  Future<void> _showDatePicker() async {
    final initialDate = _selectedDate ?? widget.initialDate ?? DateTime.now();
    final selectedDate = await showDatePicker(
      context: context,
      firstDate: widget.firstDate ?? DateTime(1950),
      initialDate: widget.lastDate != null
          ? widget.lastDate!.compareTo(initialDate) < 0
                ? widget.lastDate!
                : initialDate
          : initialDate,
      lastDate: widget.lastDate ?? DateTime(2050),
    );

    setState(() {
      _selectedDate = selectedDate;
    });

    widget.onChanged?.call(_selectedDate);
    FocusManager.instance.primaryFocus?.unfocus();
  }

  //#endregion
}
