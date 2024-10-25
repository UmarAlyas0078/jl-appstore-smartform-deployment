import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../add_rule/add_rule_controller.dart';
import 'button_smart_form.dart';

class BottomNavBar extends StatelessWidget {
  final String cancelLabel;
  final VoidCallback onCancelPressed;
  final String addLabel;
  final VoidCallback onAddPressed;

  const BottomNavBar({
    super.key,
    required this.cancelLabel,
    required this.onCancelPressed,
    required this.addLabel,
    required this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    final AddRuleController controller = Get.find();

    return BottomAppBar(
      color: Colors.white, // Set your desired background color
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ButtonSmartForm(
                  label: cancelLabel,
                  onPressed: onCancelPressed,
                  isEnable: true,
                  buttonType: ButtonType.cancel,
                ),
                const SizedBox(width: 10),
                Obx(() {
                  return ButtonSmartForm(
                    label: addLabel,
                    onPressed: onAddPressed,
                    isEnable: controller.isEnableAddButton.value,
                    buttonType: ButtonType.add,
                  );
                })
              ],
            ),
          ),
        ],
      ),
    );
  }
}
