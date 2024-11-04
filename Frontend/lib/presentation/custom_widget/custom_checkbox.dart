import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/config/app_colors.dart';
import '../../app/config/app_enum.dart';
import '../add_rule/add_rule_controller.dart';
import '../model/drop_down_item.dart';
class CustomCheckbox extends StatelessWidget {
  final dynamic currentItem;
  final FieldKey fieldKey;
  final AddRuleController addRuleController;
  final Function(DropDownItem, bool) onItemSelect;
  final Widget Function(DropDownItem) itemBuilder;

  const CustomCheckbox({
    super.key,
    required this.currentItem,
    required this.fieldKey,
    required this.addRuleController,
    required this.onItemSelect,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isChecked = addRuleController.isSelected(currentItem, fieldKey);

      return InkWell(
        onTap: () {
          onItemSelect(currentItem, !isChecked);
        },
        child: Row(
          children: [
            Checkbox(
              activeColor: AppColors.cyanShade30,
              value: isChecked,
              onChanged: (bool? value) {
                if (value != null) {
                  onItemSelect(currentItem, value);
                }
              },
            ),
            const SizedBox(width: 7),
            Flexible(
              child: itemBuilder(currentItem),
            ),
          ],
        ),
      );
    });
  }
}
