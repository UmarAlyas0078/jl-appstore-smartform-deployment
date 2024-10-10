import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/config/app_icon.dart';
import '../../home/add_direct_sale/widget/overlay_manager.dart';

typedef OnChangeFormExpandSearch = Function(String);

class ExpandableTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String titleText;
  final String? initialValue;
  final String? hintText;
  final bool expands;
  final double height;
  final Color? backgroundColor;
  final bool autoFocus;
  final TextInputType? textInputType;
  final OnChangeFormExpandSearch? onChangeFormExpandSearch;
  final bool isRequired;
  final bool isInvalid;
  final String invalidText;
  final int? limitCharacters;
  final double titleFontSize;
  final double expandableFieldTextFontSize;

  const ExpandableTextField({
    required this.titleText,
    this.controller,
    this.initialValue,
    this.hintText,
    this.expands = false,
    this.height = 40,
    this.backgroundColor = Colors.white,
    this.autoFocus = false,
    this.textInputType,
    this.onChangeFormExpandSearch,
    this.isRequired = false,
    this.isInvalid = false,
    this.invalidText = '',
    this.limitCharacters,
    this.titleFontSize = 13.0,
    this.expandableFieldTextFontSize = 13.0,
    super.key,
  });

  @override
  State<ExpandableTextField> createState() => _ExpandableTextFieldState();
}

class _ExpandableTextFieldState extends State<ExpandableTextField> {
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
        OverlayManager().overlayDropDownWidget.removeOverlay();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label with required indicator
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
        // Expandable TextFormField with bottom-right icon
        Stack(
          children: [
            // The TextFormField
            TextFormField(
              controller: widget.controller,
              keyboardType: widget.textInputType,
              autofocus: widget.autoFocus,
              initialValue: widget.initialValue,
              focusNode: _expandableTextFieldFocusNode,
              minLines: 4,
              maxLines: 4,
              maxLength: widget.limitCharacters,
              maxLengthEnforcement: widget.limitCharacters != null
                  ? MaxLengthEnforcement.enforced
                  : null,
              style: TextStyle(
                  color: const Color(0xff333333),
                  fontSize: widget.expandableFieldTextFontSize),
              textAlignVertical: TextAlignVertical.top,
              expands: false,
              decoration: InputDecoration(
                hintText: widget.hintText ?? "Enter your value",
                contentPadding: const EdgeInsets.only(
                    left: 12, top: 16, right: 12, bottom: 16),
                filled: true,
                fillColor: widget.backgroundColor,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: isShowErrorState()
                        ? AppColors.red513
                        : const Color(0xffE0E0E0),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: isShowErrorState()
                        ? AppColors.red513
                        : const Color(0xff428BCA),
                  ),
                ),
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: widget.expandableFieldTextFontSize,
                ),
              ),
            ),
            // Icon at the bottom-right corner
            Positioned(
              right: 0,
              bottom: 2,
              width: 10,
              height: 10,
              child: AppIcon.iconExpand.widget(),
            ),
            if (isShowErrorState()) ...[
              Positioned(
                left: 0,
                bottom: 0,
                child: AppText.primary(
                  _requiredFieldText,
                  fontSize: 11,
                  color: AppColors.red513,
                ),
              )
            ]
          ],
        ),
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

  @override
  void dispose() {
    _expandableTextFieldFocusNode
        .dispose(); // Clean up the focus node when not needed
    super.dispose();
  }
}
