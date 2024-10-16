import 'package:flutter/material.dart';
import '../../../app/config/app_colors.dart';
import '../app_text.dart';

typedef OnChangedSearchTextField = Function(String);

class SearchTextField extends StatelessWidget {
  const SearchTextField({
    this.controller,
    this.initialValue,
    this.hintText,
    this.height = 40,
    this.fontSize = 14,
    this.backgroundColor = AppColors.greyFEF,
    this.labelColor = Colors.black,
    this.autoFocus = false,
    this.textInputType,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.onFieldSubmitted,
    this.textAlign = TextAlign.left,
    super.key,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? hintText;
  final double height;
  final Color backgroundColor;
  final Color labelColor;
  final bool autoFocus;
  final double fontSize;
  final TextInputType? textInputType;
  final OnChangedSearchTextField? onChanged;
  final OnChangedSearchTextField? onFieldSubmitted;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextFormField(
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
        keyboardType: textInputType,
        autofocus: autoFocus,
        controller: controller,
        initialValue: initialValue,
        textAlignVertical: TextAlignVertical.center,
        textInputAction: TextInputAction.search,
        textCapitalization: TextCapitalization.sentences,
        textAlign: textAlign,
        style: TextStyle(color: Colors.black, fontSize: fontSize),
        decoration: InputDecoration(
          isDense: true,
          alignLabelWithHint: true,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.grey90,
            ),
          ),
          focusedBorder: const OutlineInputBorder(),
          suffixIconConstraints:
              BoxConstraints.tightFor(width: height, height: height),
          filled: true,
          hintText: hintText,
          contentPadding: const EdgeInsets.only(right: 10, top: 10),
          fillColor: backgroundColor,
          hintStyle: AppText.primary(
            '',
            color: AppColors.grey60,
            fontSize: fontSize,
          ).textStyle,
        ),
      ),
    );
  }
}
