import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../home/add_direct_sale/widget/overlay_manager.dart';
import '../app_text.dart';

typedef OnChangedFormTextField = Function(String);

class FormTextField extends StatefulWidget {
  const FormTextField({
    required this.titleText,
    this.controller,
    this.initialValue,
    this.hintText,
    this.backgroundColor = Colors.white,
    this.labelColor = const Color(0xff333333),
    this.autoFocus = false,
    this.textInputType,
    this.onChanged,
    this.prefixIcon,
    this.maxLines = 1,
    this.textAlign = TextAlign.left,
    this.isRequired = false,
    this.readOnly = false,
    this.isInvalid = false,
    this.isTelephone = false,
    this.invalidText = '',
    this.inputFormatters,
    this.enableSuggestions = true,
    this.autocorrect = true,
    this.maxLength,
    super.key,
  });

  final TextEditingController? controller;
  final String titleText;
  final String? initialValue;
  final String? hintText;
  final Color backgroundColor;
  final Color labelColor;
  final bool autoFocus;
  final TextInputType? textInputType;
  final OnChangedFormTextField? onChanged;
  final Widget? prefixIcon;
  final TextAlign textAlign;
  final int maxLines;
  final bool isRequired;
  final bool readOnly;
  final bool isInvalid;
  final bool isTelephone;
  final String invalidText;
  final List<TextInputFormatter>? inputFormatters;
  final bool enableSuggestions;
  final bool autocorrect;
  final int? maxLength;

  @override
  State<FormTextField> createState() => _FormTextFieldState();
}

class _FormTextFieldState extends State<FormTextField> {
  final FocusNode _focusNode = FocusNode();
  late bool _isInvalid;
  late String? _invalidText;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        OverlayManager().overlayDropDownWidget.removeOverlay();
      }
    });

    _isInvalid = widget.isInvalid;
    _invalidText = widget.invalidText;
  }

  @override
  void didUpdateWidget(covariant FormTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isInvalid != oldWidget.isInvalid) {
      setState(() {
        _isInvalid = widget.isInvalid;
      });
    }

    if (widget.invalidText != oldWidget.invalidText) {
      setState(() {
        _invalidText = widget.invalidText;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _buildTitle(),
        SizedBox(
          height: 32,
          child: TextFormField(
            focusNode: _focusNode,
            controller: widget.controller,
            keyboardType: widget.textInputType,
            autofocus: widget.autoFocus,
            initialValue: widget.initialValue,
            inputFormatters: widget.inputFormatters,
            enableSuggestions: widget.enableSuggestions,
            autocorrect: widget.autocorrect,
            textAlign: widget.textAlign,
            maxLines: widget.maxLines,
            readOnly: widget.readOnly,
            style: const TextStyle(fontSize: 13, color: AppColors.todoTitle),
            onChanged: _handleTextChanged,
            decoration: _inputDecoration(),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 20,
          child: _isInvalid
              ? Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: AppText.primary(
                    _invalidText!,
                    fontSize: 11,
                    color: AppColors.red513,
                  ),
                )
              : gapH16,
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: <Widget>[
          Text(
            widget.titleText,
            style: const TextStyle(
              color: AppColors.todoTitle,
              fontSize: 13.0,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (widget.isRequired)
            const Padding(
              padding: EdgeInsets.only(left: 2),
              child: Text(
                '*',
                style: TextStyle(
                  color: Color(0xffE61513),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _handleTextChanged(String value) {
    setState(() {
      widget.onChanged?.call(value);
      if (widget.maxLength != null && value.trim().length > widget.maxLength!) {
        _invalidText = LocaleKeys.errorMessage_maximum_characters_255.tr;
        _isInvalid = true;
      } else {
        _invalidText = null;
        _isInvalid = false;
      }
    });
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      suffixIconConstraints: widget.isTelephone
          ? const BoxConstraints.tightFor(
              width: 52.0,
              height: 32,
            )
          : const BoxConstraints.tightFor(
              width: 32,
              height: 32,
            ),
      contentPadding: const EdgeInsets.all(14.0).copyWith(top: 11.0),
      alignLabelWithHint: true,
      filled: true,
      isDense: true,
      fillColor: widget.backgroundColor,
      border: const OutlineInputBorder(),
      hintText: widget.hintText,
      prefixIcon: widget.prefixIcon,
      suffixIcon: _clearButton(),
      enabledBorder: _buildBorder(
          widget.isInvalid ? AppColors.red513 : const Color(0xffE0E0E0)),
      focusedBorder: _buildBorder(
          widget.isInvalid ? AppColors.red513 : const Color(0xff428BCA)),
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontSize: 13,
      ),
    );
  }

  OutlineInputBorder _buildBorder(Color color) {
    return OutlineInputBorder(borderSide: BorderSide(color: color));
  }

  Widget? _clearButton() {
    return widget.controller?.text.isNotEmpty == true
        ? IconButton(
            icon: const Icon(Icons.close_rounded,
                size: 17.0, color: AppColors.todoTitle),
            onPressed: () {
              setState(() {
                widget.controller?.clear();
                widget.onChanged?.call('');
                _invalidText = null;
                _isInvalid = false;
              });
            },
          )
        : null;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }
}
