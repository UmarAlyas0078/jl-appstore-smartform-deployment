import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/config/app_colors.dart';
import '../../app/utils/widget_extension.dart';
import 'app_text_builder.dart';

class RuleNameTextField extends StatelessWidget {
  final RxBool isError;
  final Function validateRuleName;
  final Function onClearPress;
  final TextEditingController controller;

  const RuleNameTextField({
    super.key,
    required this.isError,
    required this.validateRuleName,
    required this.onClearPress,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: isError.value
                    ? Colors.red // Red border if there's an error
                    : AppColors.grey90,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecorationExtensions.decorationHintText(
                      'Enter your value',
                    ),
                    style: AppTextBuilder.buildTextStyle(AppColors.black),
                    cursorColor: AppColors.black,
                    enabled: true,
                    onChanged: (text) {
                      validateRuleName();
                    },
                  ),
                ),
                Visibility(
                  visible: controller.text.isNotEmpty,
                  // Show when text is not empty
                  child: IconButton(
                    icon: const Icon(Icons.clear, color: AppColors.grey777),
                    onPressed: () {
                      onClearPress(); // Custom clear button action
                    },
                  ),
                ),
              ],
            ),
          ),
          _showErrorTextRuleName(isError),
        ],
      );
    });
  }

  // This method can be passed as well or remain inside the widget
  Widget _showErrorTextRuleName(RxBool isError) {
    return isError.value
        ? const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Text(
              'Please enter a valid name', // Your error text
              style: TextStyle(
                color: Colors.red,
                fontSize: 12,
              ),
            ),
          )
        : const SizedBox.shrink(); // Empty widget when no error
  }
}
