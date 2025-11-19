// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';
import '../components.dart';

/// {@template optionable}
/// An abstract class that represents a selectable option with a displayable
/// title.
///
/// Classes that implement [DSPickerItem] are used in the picker selctor view.
/// {@endtemplate}
// ignore: one_member_abstracts
abstract class DSPickerItem {
  //#region Instance methods

  /// Returns the localized display value of the option based on the given
  /// [context].
  ///
  /// This method should return a user-facing string suitable for use in
  /// dropdowns, selection lists, or radio button groups.
  String localized(BuildContext context);

  //#endregion
}

/// {@template ds_picker}
/// A generic, reusable picker widget that displays a list of selectable items
/// in a bottom sheet modal when tapped.
///
/// The [DSPicker] can be used for selecting an item from a list of options,
/// typically enums or value objects conforming to [DSPickerItem]. The picker
/// uses a custom item builder for display or provides a default implementation
/// using radio buttons via [DSPicker.options].
///
/// Once an item is selected, the [onSelection] callback is triggered with the
/// selected item. The currently selected item is shown in a read-only
/// [DSTextField].
///
/// Example:
/// ```dart
/// DSPicker<GenderOption>(
///   'Select Gender',
///   options: genderOptions,
///   initialValue: GenderOption.female,
///   onSelection: (value) => print('Selected: ${value?.title}'),
/// )
/// ```
/// {@endtemplate}
class DSPicker<Item extends DSPickerItem> extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_picker}
  const DSPicker({
    required this.options,
    required this.onSelection,
    this.initialValue,
    this.inputDecoration,
    this.itemBuilder,
    this.text,
    super.key,
  });

  //#endregion

  //#region Properties

  /// The initial value to be selected in the list.
  final Item? initialValue;

  /// The decoration to show around the text field
  final InputDecoration? inputDecoration;

  /// Builder for creating a widget for each selectable item.
  final Widget Function(BuildContext, Item)? itemBuilder;

  /// Callback triggered when the user selects an option.
  final ValueChanged<Item?> onSelection;

  /// The list of options to display.
  final List<Item> options;

  /// An optional text to display.
  final String? text;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      onTapInside: (_) {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (context) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: context.theme.sizeTheme.x(70),
              ),
              child: IntrinsicHeight(
                child: _BottomSheetContent(
                  initialValue: initialValue,
                  itemBuilder: itemBuilder,
                  onSelection: onSelection,
                  options: options,
                ),
              ),
            );
          },
        );
      },
      child: DSTextField(
        initialValue: text ?? initialValue?.localized(context),
        readOnly: true,
        inputDecoration: inputDecoration,
      ),
    );
  }

  //#endregion
}

class _BottomSheetContent<Item extends DSPickerItem> extends StatefulWidget {
  //#region Initializer

  const _BottomSheetContent({
    required this.itemBuilder,
    required this.options,
    required this.onSelection,
    this.initialValue,
    super.key,
  });

  //#endregion

  //#region Properties

  /// The initial value to be selected in the list.
  final Item? initialValue;

  /// Builder for creating a widget for each selectable item.
  final Widget Function(BuildContext, Item)? itemBuilder;

  /// Callback triggered when the user selects an option.
  final ValueChanged<Item?> onSelection;

  /// The list of options to display.
  final List<Item> options;

  //#endregion

  //#region Overriden methods

  @override
  State createState() => _BottomSheetContentState<Item>();

  //#endregion
}

class _BottomSheetContentState<Item extends DSPickerItem>
    extends State<_BottomSheetContent<Item>> {
  //#region Properties

  Item? _selectedOption;

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: theme.spacingTheme.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final option in widget.options) ...[
            InkWell(
              onTap: () => _onSelect(context, option),
              child:
                  widget.itemBuilder?.call(context, option) ??
                  SizedBox(
                    height: theme.sizeTheme.x14,
                    child: IgnorePointer(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: theme.spacingTheme.lg,
                        ),
                        child: DSRadio<Item?>(
                          title: option.localized(context),
                          groupValue: _selectedOption,
                          value: option,
                          onChanged: (value) => (),
                        ),
                      ),
                    ),
                  ),
            ),
            if (option != widget.options.last) const Divider(),
          ],
        ],
      ),
    );
  }

  @override
  void initState() {
    _selectedOption = widget.initialValue;

    super.initState();
  }

  //#endregion

  //#region Private methods

  Future<void> _onSelect(BuildContext context, Item option) async {
    setState(() => _selectedOption = option);

    await Future.delayed(const Duration(milliseconds: 350), () {
      if (context.mounted) {
        widget.onSelection(option);
        Navigator.pop(context);
      }
    });
  }

  //#endregion
}
