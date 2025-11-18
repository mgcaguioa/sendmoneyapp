import 'package:flutter/material.dart';

class AppTextFormField extends StatefulWidget {
  const AppTextFormField({
    super.key,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    required this.hintText,
    this.suffixIcon,
    this.readOnly = true,
    this.prefixIcon,
    this.onChanged,
    this.expand,
    this.hasLimit = false,
    this.limitCount = 0,
    this.autofillHints,
    this.maxLines,
    this.fillColor,
    this.textColor,
    this.hintColor,
    this.isEditable = true,
    this.label,
    this.hasLabel = false,
    this.focusNode,
  });

  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final dynamic hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Function(String)? onChanged;

  final bool readOnly;
  final bool? expand;
  final bool hasLimit;
  final int limitCount;
  final List<String>? autofillHints;
  final int? maxLines;
  final bool? isEditable;
  final Color? fillColor;
  final Color? textColor;
  final Color? hintColor;
  final bool? hasLabel;
  final String? label;
  final FocusNode? focusNode;

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  late FocusNode _internalFocusNode;

  @override
  void initState() {
    super.initState();
    _internalFocusNode = widget.focusNode ?? FocusNode();

    _internalFocusNode.addListener(() {
      if (!_internalFocusNode.hasFocus) {
        final trimmed = widget.controller.text.trim();
        if (trimmed != widget.controller.text) {
          widget.controller.text = trimmed;
          widget.controller.selection = TextSelection.collapsed(
            offset: trimmed.length,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _internalFocusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: widget.controller,
      builder: (BuildContext context, TextEditingValue value, Widget? child) {
        return TextFormField(
          enabled: widget.isEditable,
          controller: widget.controller,
          focusNode: _internalFocusNode,
          autofillHints: widget.autofillHints,
          expands: widget.expand ?? false,
          maxLines: widget.obscureText ? 1 : null,
          minLines: null,
          textAlign: TextAlign.start,
          textAlignVertical: widget.expand != null
              ? widget.expand!
                    ? TextAlignVertical.top
                    : TextAlignVertical.center
              : TextAlignVertical.center,
          decoration: InputDecoration(
            hintText: widget.hintText,
            filled: widget.fillColor != null,
            fillColor: widget.fillColor,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 11,
            ),
            suffixIcon: widget.suffixIcon,
            prefixIcon: widget.prefixIcon,
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                // color: context.colorScheme.borderFixed,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                // color: context.colorScheme.borderFixed,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                // color: context.colorScheme.disabled,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                // color: context.colorScheme.error,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                // color: context.colorScheme.error,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          obscureText: widget.obscureText,
          onChanged: (String value) {
            if (widget.onChanged != null) widget.onChanged!(value);
          },
        );
      },
    );
  }
}
