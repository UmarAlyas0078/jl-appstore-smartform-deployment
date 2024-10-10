import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/config/app_colors.dart';
typedef OnChangeForm = Function(String);

class FormFieldText extends StatefulWidget {
  final TextEditingController? controller;
  final String titleText;
  final String? initialValue;
  final String? hintText;
  final bool expands;
  final double height;
  final Color? backgroundColor;
  final bool autoFocus;
  final TextInputType? textInputType;
  final OnChangeForm? onChangeForm;
  final Widget? prefixIcon;
  final bool isRequired;
  final bool isInvalid;
  final String invalidText;
  final int? limitCharacters;
  final double titleFontSize;
  final bool isTelephone;
  final double expandableFieldTextFontSize;

  const FormFieldText({
    required this.titleText,
    this.controller,
    this.initialValue,
    this.hintText,
    this.expands = false,
    this.height = 32.0,
    this.backgroundColor = Colors.white,
    this.autoFocus = false,
    this.textInputType,
    this.onChangeForm,
    this.isRequired = false,
    this.isInvalid = false,
    this.prefixIcon,
    this.isTelephone = false,
    this.invalidText = '',
    this.limitCharacters,
    this.titleFontSize = 13.0,
    this.expandableFieldTextFontSize = 13.0,
    super.key,
  });

  @override
  State<FormFieldText> createState() => _ExpandableTextFieldState();
}

class _ExpandableTextFieldState extends State<FormFieldText> {
  /// Field required warning
  var _requiredFieldText = LocaleKeys.errorMessage_field_is_required.tr;
  final FocusNode _expandableTextFieldFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    if (widget.invalidText.isNotEmpty) {
      _requiredFieldText = widget.invalidText;
    }
    _expandableTextFieldFocusNode.addListener(() {
      if (_expandableTextFieldFocusNode.hasFocus) {
        // When the text field gains focus, remove the overlay
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: <Widget>[
            Container(
              padding: const EdgeInsets.only(top: 5, bottom: 5),
              child: Row(
                children: <Widget>[
                  Text(
                    widget.titleText,
                    style: TextStyle(
                      color: AppColors.todoTitle,
                      fontWeight: FontWeight.w600,
                      fontSize: widget.titleFontSize,
                    ),
                  ),
                  if (widget.isRequired) ...[
                    const SizedBox(width: 2),
                    const Text(
                      '*',
                      style: TextStyle(
                          color: Color(0xffE61513),
                          fontWeight: FontWeight.w600),
                    ),
                  ]
                ],
              ),
            ),
          ],
        ),
        SizedBox(
          height: widget.height,
          child: TextFormField(
            onChanged: (String value) {
              setState(() {
                if (widget.onChangeForm != null) {
                  widget.onChangeForm!(value);
                }
              });
            },
            focusNode: _expandableTextFieldFocusNode,
            keyboardType: widget.textInputType,
            autofocus: widget.autoFocus,
            controller: widget.controller,
            initialValue: widget.initialValue,
            enableSuggestions: true,
            autocorrect: true,
            textAlignVertical: TextAlignVertical.center,
            textCapitalization: TextCapitalization.sentences,
            textAlign: TextAlign.left,
            cursorColor: AppColors.blueCA,
            maxLines: 1,
            readOnly: false,
            style: const TextStyle(color: AppColors.todoTitle, fontSize: 13),
            decoration: InputDecoration(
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
              prefixIcon: widget.prefixIcon,
              fillColor: widget.backgroundColor,
              border: const OutlineInputBorder(),
              hintText: widget.hintText,
              suffixIcon: _clearButton,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.isInvalid
                      ? AppColors.red513
                      : const Color(0xffE0E0E0),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.isInvalid
                      ? AppColors.red513
                      : const Color(0xff428BCA),
                ),
              ),
              hintStyle: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),
        ),
        if (isShowErrorState()) ...[
          gapH2,
          AppText.primary(
            _requiredFieldText,
            fontSize: 11,
            color: AppColors.red513,
          )
        ],
      ],
    );
  }

  bool isShowErrorState() {
    if (widget.isRequired &&
        widget.isInvalid &&
        (widget.controller?.text == null ||
            widget.controller?.text.trim().isEmpty == true)) {
      return true;
    } else {
      return false;
    }
  }

  Widget? get _clearButton {
    if (widget.controller != null && widget.controller!.text.isNotEmpty) {
      return InkWell(
        onTap: () {
          setState(() {
            widget.controller!.clear();
            widget.onChangeForm?.call('');
          });
        },
        child: const Icon(
          Icons.close_rounded,
          color: AppColors.todoTitle,
        ),
      );
    }

    return null;
  }

  @override
  void dispose() {
    _expandableTextFieldFocusNode
        .dispose(); // Clean up the focus node when not needed
    super.dispose();
  }
}
