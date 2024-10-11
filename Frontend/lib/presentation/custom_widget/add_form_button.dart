import 'package:flutter/material.dart';

import '../../app/config/app_colors.dart';
import '../widgets/app_text.dart';

class AddFormsButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AddFormsButton({Key? key, required this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(
          color: AppColors.grey80, // Border color
          width: 1, // Border width
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4), // Rounded corners
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 12,
        ), // Button padding
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Adjust size to fit content
        children: [
          const Icon(Icons.add, color: AppColors.grey30), // Icon on the left
          const SizedBox(width: 8), // Spacing between icon and text
          AppText.primary(
            'Add Forms',
            color: AppColors.grey30,
            fontSize: 14,
            fontWeight: FontWeightType.regular,
          ),
        ],
      ),
    );
  }
}
