import 'package:direct_sale/app/utils/sizes.dart';
import 'package:flutter/material.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/config/app_icon.dart';
import '../../home/add_direct_sale/widget/overlay_manager.dart';
import '../app_text.dart';

typedef OnChangedNumericDropDownTextField = Function(String);

class GenericNumericTextField extends StatefulWidget {
  const GenericNumericTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.hintText,
    required this.titleText,
    this.titleFontSize = 14,
    this.height = 40,
    this.errorText,
    this.backgroundColor = Colors.white,
    this.labelColor = const Color(0xff333333),
    this.autoFocus = false,
    this.textInputType = const TextInputType.numberWithOptions(decimal: true),
    this.onChanged,
    this.prefixIcon,
    this.textAlign = TextAlign.right,
    this.isRequired = false,
    this.isInvalid = false,
    this.invalidText = '',
    this.borderColor = const Color(0xffE0E0E0),
    this.isReadOnly = false,
    this.isSuffixIconRequired = false,
    this.textFontSize = 14,
    this.incrementDecrementIcons =
        const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
    this.showPrefixSymbol = false,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? hintText;
  final String titleText;
  final double titleFontSize;
  final double height;
  final Color backgroundColor;
  final Color labelColor;
  final bool autoFocus;
  final TextInputType? textInputType;
  final OnChangedNumericDropDownTextField? onChanged;
  final Widget? prefixIcon;
  final TextAlign textAlign;
  final bool isRequired;
  final bool isInvalid;
  final String invalidText;
  final String? errorText;
  final Color borderColor;
  final bool isReadOnly;
  final bool isSuffixIconRequired;
  final double textFontSize;
  final Widget? incrementDecrementIcons;
  final bool showPrefixSymbol;

  @override
  State<GenericNumericTextField> createState() =>
      _GenericNumericTextFieldState();
}

class _GenericNumericTextFieldState extends State<GenericNumericTextField> {
  late FocusNode _focusNode;
  bool isHovered = false;

  @override
  void initState() {
    _focusNode = FocusNode()
      ..addListener(
        () => OverlayManager().overlayDropDownWidget.removeOverlay(),
      );
    super.initState();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _incrementDecrement(bool isIncrement) {
    int currentValue = int.tryParse(widget.controller?.text ?? '0') ?? 0;
    widget.controller?.text =
        (isIncrement ? ++currentValue : --currentValue).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(),
        MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          child: _buildTextField(),
        ),
        if (widget.isInvalid) ...{
          _buildErrorText(),
        } else ...{
          gapH16,
        }
      ],
    );
  }

  Widget _buildTitle() => Padding(
        padding: const EdgeInsets.only(top: 5, bottom: 5),
        child: Row(
          children: [
            Text(widget.titleText,
                style: TextStyle(
                    color: widget.labelColor,
                    fontWeight: FontWeight.w600,
                    fontSize: widget.titleFontSize)),
            if (widget.isRequired)
              const Text(
                '*',
                style: TextStyle(
                  color: Color(0xffE61513),
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      );

  Widget _buildTextField() => Container(
        height: widget.height,
        decoration: BoxDecoration(
          color: widget.isReadOnly
              ? const Color(0xffEFEFEF)
              : widget.backgroundColor,
          border: Border.all(
            color: widget.isInvalid
                ? AppColors.red513
                : _focusNode.hasFocus
                    ? AppColors.blueCA
                    : widget.borderColor,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            if (widget.showPrefixSymbol) _buildPrefixSymbol(),
            Expanded(
              child: TextFormField(
                controller: widget.controller,
                focusNode: _focusNode,
                keyboardType: widget.textInputType,
                autofocus: widget.autoFocus,
                readOnly: widget.isReadOnly,
                textAlign: widget.textAlign,
                style: TextStyle(
                  fontSize: widget.textFontSize,
                  color: const Color(0xff333333),
                ),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  border: InputBorder.none,
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                      color: const Color(0xff777777),
                      fontSize: widget.textFontSize),
                  prefixIcon: widget.prefixIcon,
                  suffixIcon: widget.isSuffixIconRequired && isHovered
                      ? _buildIncrementDecrementIcons()
                      : null,
                ),
                onChanged: widget.onChanged,
                onTap: () {
                  if (!widget.isReadOnly) {
                    widget.controller?.selection = TextSelection(
                      baseOffset: 0,
                      extentOffset: widget.controller?.text.length ?? 0,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      );

  Widget _buildPrefixSymbol() => Row(
        children: [
          SizedBox(
            width: 33,
            height: widget.height,
            child: Center(
              child: AppText.primary(
                '£',
                color: AppColors.black333,
                fontSize: widget.textFontSize,
              ),
            ),
          ),
          VerticalDivider(
            width: 1,
            color: widget.isInvalid ? AppColors.red513 : AppColors.black0E0,
          ),
        ],
      );

  Widget _buildIncrementDecrementIcons() => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => _incrementDecrement(true),
            child: AppIcon.iconStepUp.widget(
              width: 12,
              height: 12,
            ),
          ),
          const SizedBox(
            height: 2,
          ),
          GestureDetector(
            onTap: () => _incrementDecrement(false),
            child: AppIcon.iconStepDown.widget(
              width: 12,
              height: 12,
            ),
          ),
        ],
      );

  Widget _buildErrorText() => Padding(
        padding: const EdgeInsets.only(top: 2),
        child: AppText.primary(
          widget.invalidText.isEmpty
              ? widget.errorText ?? ''
              : widget.invalidText,
          fontSize: 11,
          color: AppColors.red513,
        ),
      );
}
