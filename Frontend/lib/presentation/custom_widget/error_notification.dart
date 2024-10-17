import 'package:flutter/material.dart';

import '../../app/config/app_colors.dart';
import '../../app/config/app_icon.dart';
import '../widgets/app_text.dart';

class ErrorNotification extends StatelessWidget {
  final String message;
  final VoidCallback onPressed;

  const ErrorNotification({
    super.key,
    required this.message,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 15), // Adjust the height as needed
        Container(
          width: double.infinity,
          color: AppColors.redTint90,
          child: OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(
                color: AppColors.redTint80,
                width: 1, // Border width
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4), // Rounded corners
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 20,
              ), // Button padding
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              // Align items to the start
              mainAxisSize: MainAxisSize.max,
              // Make the row take the maximum width
              children: [
                AppIcon.icWarningError.widget(), // Icon on the left
                const SizedBox(width: 8), // Spacing between icon and text
                Expanded(
                  // Allows text to take available space and ensure left alignment
                  child: AppText.primary(
                    message,
                    color: AppColors.redShade10,
                    fontSize: 13,
                    fontWeight: FontWeightType.regular,
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
