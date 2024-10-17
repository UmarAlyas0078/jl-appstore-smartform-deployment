import 'package:flutter/material.dart';
import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/presentation/widgets/app_text.dart';

class ButtonSmartForm extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isEnable;

  const ButtonSmartForm({
    super.key,
    required this.label,
    required this.onPressed, required this.isEnable,
  });

  @override
  _ButtonSmartFormState createState() => _ButtonSmartFormState();
}

class _ButtonSmartFormState extends State<ButtonSmartForm> {

  void _toggleButton() {
    setState(() {
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 32,
      child: TextButton(
        onPressed: _toggleButton,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.grey95,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4), // Optional border radius
          ),
        ),
        child: AppText.primary(
          widget.label,
          fontSize: 14,
          fontWeight: FontWeightType.regular,
          color: widget.isEnable ? AppColors.black333 : AppColors.grey70,
        ),
      ),
    );
  }
}
