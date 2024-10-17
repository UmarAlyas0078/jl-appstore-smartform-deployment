import 'package:flutter/material.dart';

import '../../app/config/app_colors.dart';
import '../widgets/app_text.dart';

class AppTextBuilder {
  static AppText _buildAppText({
    required String text,
    required Color color,
    FontWeightType fontWeight = FontWeightType.regular,
    double fontSize = 13,
    bool isMandatory = false,
  }) {
    return AppText.mandatory(text,
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: color,
        isMandatory: isMandatory);
  }

  // Helper function for convenience
  static AppText titleNote() {
    return _buildAppText(
      text: 'Using names will help manage configurations by purpose.',
      color: AppColors.grey777,
      fontWeight: FontWeightType.semiBold,
      fontSize: 11,
    );
  }

  static AppText semiBoldWithMandatory(String text) {
    return _buildAppText(
      text: text,
      color: AppColors.black,
      fontWeight: FontWeightType.semiBold,
      fontSize: 13,
      isMandatory: true,
    );
  }

  static AppText semiBoldTitle(String text, Color appColor) {
    return _buildAppText(
      text: text,
      color: appColor,
      fontWeight: FontWeightType.semiBold,
      fontSize: 13,
    );
  }

  static AppText textViewTrigger(String actionTrigger) {
    return _buildAppText(
      text: actionTrigger,
      color: AppColors.black,
      fontWeight: FontWeightType.semiBold,
      fontSize: 16,
    );
  }

  static AppText boldTitle(String text) {
    return _buildAppText(
      text: text,
      color: AppColors.black, // Default color for bold title
      fontWeight: FontWeightType.bold,
      fontSize: 24,
    );
  }

  static AppText textViewAction(String action) {
    return _buildAppText(
      text: action,
      color: AppColors.grey30,
      fontWeight: FontWeightType.regular,
      fontSize: 11,
    );
  }

  // Additional utility function for text style (if needed)
  static TextStyle buildTextStyle(Color color) {
    return AppText.primary(
      'Enter your value',
      fontSize: 13,
      fontWeight: FontWeightType.regular,
      color: color,
    ).textStyle!;
  }
}
