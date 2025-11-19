// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../extensions/extensions.dart';
import '../../typography/ds_text_style.dart';

/// Enum representing the different modes for the clear
/// button in a DSTextField.
enum DSTextFieldClearButtonMode {
  /// Delete button is always displayed.
  always,

  /// Delete button is never displayed.
  never,

  /// Delete button is displayed while editing.
  whileEditing,
}

/// {@template ds_textfield}
/// A custom text field widget that provides flexible input capabilities.
///
/// This widget extends the [StatefulWidget] class and is used to
/// create a text field with additional flexibility for user input.
/// It can be customized with various properties such as text styling,
/// input validation, and more.
///
/// Example usage:
/// ```dart
/// DSTextField(
///   hintText: 'Enter your name',
///   onChanged: (value) {
///     print('Input value: $value');
///   },
/// )
/// ```
/// {@endtemplate}
class DSTextField extends StatefulWidget {
  //#region Initializer

  /// {@macro ds_textfield}
  const DSTextField({
    this.autocorrect = true,
    this.autofillHints,
    this.autofocus = false,
    this.clearButtonMode = DSTextFieldClearButtonMode.never,
    this.enabled = true,
    this.focusNode,
    this.initialValue,
    this.inputDecoration,
    this.inputFormatters,
    this.keyboardType,
    this.maxLength,
    this.maxLines,
    this.obscureText = false,
    this.onChanged,
    this.onClear,
    this.onEditingComplete,
    this.onSubmitted,
    this.onTap,
    this.onTapOutside,
    this.readOnly = false,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    super.key,
  });

  /// Whether the [DSTextField] should autocorrect the text
  final bool autocorrect;

  /// Whether the [DSTextField] should present hints
  final List<String>? autofillHints;

  /// Whether the [DSTextField] should auto focus
  final bool autofocus;

  /// Defines the clear button mode for this [DSTextField]
  ///
  /// never by default
  final DSTextFieldClearButtonMode clearButtonMode;

  /// Whether the [DSTextField] should be enabled
  final bool enabled;

  /// Defines the keyboard focus for this [DSTextField]
  final FocusNode? focusNode;

  /// The initial value of this [DSTextField]
  final String? initialValue;

  /// The decoration to show around the text field
  final InputDecoration? inputDecoration;

  /// List of formatters to apply in this [DSTextField]
  final List<TextInputFormatter>? inputFormatters;

  /// Defines the keyboard type for this [DSTextField]
  final TextInputType? keyboardType;

  /// Max number of characters accepted for this [DSTextField]
  final int? maxLength;

  /// which determines whether the field should fill the height of its parent.
  final int? maxLines;

  /// Whether is a secure entry field
  final bool obscureText;

  /// Called when the user initiates a change to the TextField's
  /// value: when they have inserted or deleted text.
  final ValueChanged<String>? onChanged;

  /// Called when the user clears the textfield content.
  final VoidCallback? onClear;

  /// Called when the editing has been completed.
  final VoidCallback? onEditingComplete;

  /// Called when the textfield has been submmited.
  final ValueChanged<String>? onSubmitted;

  /// Called for each distinct tap.
  final VoidCallback? onTap;

  /// Called for each tap down that occurs outside of the [TextFieldTapRegion]
  /// group when the text field is focused.
  final void Function(PointerDownEvent)? onTapOutside;

  /// Whether the text can be changed.
  final bool readOnly;

  /// The capitalization type to use in the [DSTextField]
  final TextCapitalization textCapitalization;

  /// The type of action button to use for the keyboard.
  final TextInputAction? textInputAction;

  //#region Overriden methods

  @override
  State createState() => _DSTextFieldState();

  //#endregion
}

class _DSTextFieldState extends State<DSTextField>
    with SingleTickerProviderStateMixin {
  //#region Private properties

  late AnimationController _animationController;
  late Animation<Color?> _colorAnimation;
  late TextEditingController _effectiveController;
  late FocusNode _focusNode;
  late Animation<Offset> _positionAnimation;
  late TextSelection _selection;
  late Animation<double> _sizeAnimation;

  //#endregion

  //#region Computed Properties

  /// Returns the [BoxDecoration] to paint around the [DSTextField].
  /// This method calculates the border color based on the focus state and
  /// error state.
  BoxDecoration get _boxDecoration {
    final isFocused = _focusNode.hasFocus && !widget.readOnly;
    final theme = context.theme;
    var borderColor = !isFocused || !widget.enabled
        ? theme.dsColorScheme.neutral.shade70
        : theme.colorScheme.primary;

    if (_hasError) {
      borderColor = theme.colorScheme.error;
    }

    return BoxDecoration(
      border: Border.all(color: borderColor, width: _hasError ? 2 : 1),
      borderRadius: BorderRadius.circular(theme.radiusTheme.md),
    );
  }

  /// Returns whether the [DSTextField] has an error.
  /// This is determined by checking if the inputDecoration has an errorText.
  bool get _hasError => widget.inputDecoration?.errorText != null;

  /// A text to show below the [DSTextField].
  /// This method checks for errorText and helperText in the inputDecoration.
  String? get _helperText {
    if (widget.inputDecoration?.errorText != null &&
        widget.inputDecoration!.errorText!.isNotEmpty) {
      return widget.inputDecoration!.errorText;
    }

    if (widget.inputDecoration?.helperText != null &&
        widget.inputDecoration!.helperText!.isNotEmpty) {
      return widget.inputDecoration?.helperText;
    }

    return null;
  }

  /// Returns the [InputDecoration] for the underlying [TextField].
  /// This method provides a consistent decoration for the text field.
  InputDecoration get _inputDecoration {
    return InputDecoration(
      border: InputBorder.none,
      counterText: '',
      focusedBorder: InputBorder.none,
      enabledBorder: InputBorder.none,
      errorBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      hintStyle: Theme.of(context).textTheme.bodyMedium,
      isDense: true,
    );
  }

  /// Returns whether the clear button should be shown.
  /// This method checks the clearButtonMode and the current text state.
  bool get _isClearButtonVisible {
    if (!widget.enabled) return false;

    switch (widget.clearButtonMode) {
      case DSTextFieldClearButtonMode.always:
        return true;

      case DSTextFieldClearButtonMode.whileEditing:
        return _effectiveController.text.isNotEmpty;

      case DSTextFieldClearButtonMode.never:
        return false;
    }
  }

  /// Returns the [TextStyle] to be applied.
  /// This method provides a consistent text style for the text field.
  TextStyle get _style {
    return context.theme.textTheme.labelLarge?.copyWith(
          color: context.theme.dsColorScheme.primaryTextColor,
        ) ??
        DSTextStyle.labelLarge;
  }

  //#endregion

  //#region Overriden methods

  @override
  void initState() {
    _focusNode = widget.focusNode ?? FocusNode();
    _effectiveController = TextEditingController(text: widget.initialValue);

    /// This is used to rebuild the screen when the clear button is tapped
    _effectiveController.addListener(() => setState(() => {}));
    _focusNode.addListener(_onFocusChange);

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );

    _positionAnimation =
        Tween(
          begin: const Offset(0, 0.45),
          end: const Offset(0, -0.15),
        ).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.ease),
        );

    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _colorAnimation =
        ColorTween(
          begin: _style.color,
          end: context.theme.dsColorScheme.primary,
        ).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.ease),
        );

    _sizeAnimation =
        Tween<double>(
          begin: _style.fontSize,
          end: (_style.fontSize ?? 0) * 0.7,
        ).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.ease),
        );

    if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
      _animationController.value = 1;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _effectiveController.dispose();
    _focusNode.dispose();

    super.dispose();
  }

  @override
  void didUpdateWidget(covariant DSTextField oldWidget) {
    if (oldWidget.initialValue != widget.initialValue) {
      _selection = _effectiveController.selection;

      final newText = _effectiveController.text = widget.initialValue ?? '';

      if (_selection.end > newText.length) {
        // Creates a collapsed selection at the given text position.
        _selection = TextSelection.fromPosition(
          TextPosition(offset: newText.length),
        );
      }

      _effectiveController.selection = _selection;

      if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
        _animationController.value = 1;
      }
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        if (!_focusNode.hasFocus) _focusNode.requestFocus();
        widget.onTap?.call();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: _boxDecoration,
            padding: EdgeInsets.symmetric(
              horizontal: theme.sizeTheme.md,
              vertical: theme.spacingTheme.sm,
            ),
            child: Row(
              spacing: theme.spacingTheme.sm,
              children: [
                _Prefix(inputDecoration: widget.inputDecoration),
                Expanded(
                  child: Stack(
                    children: [
                      _buildTextField(context),
                      if (widget.inputDecoration?.hintText != null &&
                          widget.inputDecoration!.hintText!.isNotEmpty)
                        _buildAnimatedText(context),
                    ],
                  ),
                ),
                if (_isClearButtonVisible) ...[
                  SizedBox(width: theme.spacingTheme.sm),
                  GestureDetector(
                    child: const Icon(Icons.clear),
                    onTap: () {
                      _effectiveController.text = '';
                      widget.onClear?.call();

                      if (!_focusNode.hasFocus &&
                          (!widget.readOnly && widget.enabled)) {
                        _animationController.reverse();
                      }
                    },
                  ),
                ],
                _Suffix(inputDecoration: widget.inputDecoration),
              ],
            ),
          ),
          if (_helperText != null) _buildHelperText(context),
        ],
      ),
    );
  }

  //#endregion

  //#region Private methods

  Widget _buildAnimatedText(BuildContext context) {
    final theme = context.theme;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return SlideTransition(
          position: _positionAnimation,
          child: Text(
            widget.inputDecoration?.hintText ?? '',
            style: _style.copyWith(
              fontSize: _sizeAnimation.value,
              color: _hasError
                  ? theme.colorScheme.error
                  : !_focusNode.hasFocus
                  ? theme.dsColorScheme.primaryTextColor
                  : _colorAnimation.value,
            ),
          ),
        );
      },
    );
  }

  Widget _buildHelperText(BuildContext context) {
    final theme = context.theme;

    return Padding(
      padding: EdgeInsets.only(
        left: theme.spacingTheme.md,
        top: theme.spacingTheme.md,
      ),
      child: Text(
        _helperText!,
        textAlign: TextAlign.left,
        style: theme.textTheme.labelSmall?.copyWith(
          color: _hasError
              ? theme.colorScheme.error
              : theme.dsColorScheme.primaryTextColor,
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context) {
    final theme = context.theme;
    final disabledColor = theme.disabledColor;

    return Padding(
      padding: EdgeInsets.only(top: theme.textTheme.labelSmall?.fontSize ?? 0),
      child: TextField(
        autocorrect: widget.autocorrect,
        autofocus: widget.autofocus,
        controller: _effectiveController,
        autofillHints: widget.autofillHints,
        cursorHeight: theme.textTheme.labelLarge?.fontSize ?? 0,
        cursorColor: theme.dsColorScheme.primaryTextColor,
        decoration: _inputDecoration,
        maxLines: widget.obscureText ? 1 : widget.maxLines,
        enabled: widget.enabled,
        focusNode: _focusNode,
        inputFormatters: widget.inputFormatters,
        keyboardType: widget.keyboardType,
        maxLength: widget.maxLength,
        obscureText: widget.obscureText,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        onTap: widget.onTap,
        onTapOutside: widget.onTapOutside,
        readOnly: widget.readOnly,
        style: _style.copyWith(color: widget.enabled ? null : disabledColor),
        textAlign: TextAlign.left,
        textCapitalization: widget.textCapitalization,
        textInputAction: widget.textInputAction,
      ),
    );
  }

  void _onFocusChange() {
    if (!widget.enabled || widget.readOnly) return;

    if (!_focusNode.hasFocus) {
      if (_effectiveController.text.trim().isEmpty) {
        _effectiveController.clear();
      }

      if (_effectiveController.text.isEmpty &&
          _animationController.isCompleted) {
        _animationController.reverse();
      }

      widget.onEditingComplete?.call();
    } else if (_effectiveController.text.isEmpty) {
      _animationController.forward();
    }

    setState(() {});
  }

  //#endregion
}

class _Prefix extends StatelessWidget {
  //#region Initializer

  const _Prefix({required this.inputDecoration});

  //#endregion

  final InputDecoration? inputDecoration;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (inputDecoration?.prefixIcon != null) ...[
          inputDecoration!.prefixIcon!,
        ],
        if (inputDecoration?.prefixText != null) ...[
          Text(
            inputDecoration!.prefixText!,
            style: inputDecoration?.prefixStyle,
          ),
        ],
        if (inputDecoration?.prefix != null) ...[inputDecoration!.prefix!],
      ],
    );
  }

  //#endregion
}

class _Suffix extends StatelessWidget {
  //#region Initializer

  const _Suffix({required this.inputDecoration});

  //#endregion

  final InputDecoration? inputDecoration;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (inputDecoration?.suffix != null) ...[inputDecoration!.suffix!],
        if (inputDecoration?.suffixText != null) ...[
          Text(
            inputDecoration!.suffixText!,
            style: inputDecoration?.suffixStyle,
          ),
        ],
        if (inputDecoration?.suffixIcon != null) ...[
          inputDecoration!.suffixIcon!,
        ],
      ],
    );
  }

  //#endregion
}
