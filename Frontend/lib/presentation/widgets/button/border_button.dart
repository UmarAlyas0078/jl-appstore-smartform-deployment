import 'package:flutter/material.dart';

import '../app_text.dart';

class BorderButton extends StatelessWidget {
  const BorderButton({
    required this.title,
    this.height = 40,
    this.padding,
    this.color = const Color(0xff0099a5),
    this.textColor = Colors.white,
    this.radius = 4,
    this.fontWeight = FontWeightType.semiBold,
    this.fontSize = 14,
    this.borderColor = const Color(0xffCCCCCC),
    required this.onPressed,
    Key? key,
  }) : super(key: key);

  final String title;
  final double height;
  final double fontSize;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color textColor;
  final double radius;
  final VoidCallback onPressed;
  final Color borderColor;
  final FontWeightType? fontWeight;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(
          color: borderColor,
        ),
      ),
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: height,
          padding: padding,
          alignment: Alignment.center,
          child: AppText.primaryButton(
            title,
            color: textColor,
            fontWeight: fontWeight,
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}
