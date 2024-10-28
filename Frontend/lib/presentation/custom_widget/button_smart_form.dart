import 'package:flutter/material.dart';
import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/presentation/widgets/app_text.dart';

class ButtonSmartForm extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isEnable;
  final ButtonType buttonType;

  const ButtonSmartForm({
    super.key,
    required this.label,
    required this.onPressed,
    required this.isEnable,
    required this.buttonType,
  });

  @override
  _ButtonSmartFormState createState() => _ButtonSmartFormState();
}

class _ButtonSmartFormState extends State<ButtonSmartForm> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 32,
      child: TextButton(
        onPressed: widget.isEnable ? widget.onPressed : null,
        style: TextButton.styleFrom(
          backgroundColor: getBgColorByType(widget.buttonType, widget.isEnable),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: AppText.primary(
          widget.label,
          fontSize: 14,
          fontWeight: FontWeightType.regular,
          color: getBgColorTextByType(widget.buttonType, widget.isEnable),
        ),
      ),
    );
  }

  Color getBgColorByType(ButtonType type, bool isEnable) {
    if (type == ButtonType.add) {
      return widget.isEnable
          ? AppColors.cyanShade30
          : AppColors.grey95; // Change color if disabled
    } else {
      return AppColors.grey95;
    }
  }

  Color getBgColorTextByType(ButtonType type, bool isEnable) {
    if (type == ButtonType.add) {
      return widget.isEnable
          ? AppColors.white
          : AppColors.grey70; // Change color if disabled
    } else {
      return AppColors.black333;
    }
  }
}

enum ButtonType { cancel, add }
