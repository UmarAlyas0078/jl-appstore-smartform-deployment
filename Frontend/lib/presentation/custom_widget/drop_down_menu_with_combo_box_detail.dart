import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/presentation/rule_detail/rule_detail_controller.dart';

import '../../app/config/app_colors.dart';
import '../../app/config/app_enum.dart';
import '../model/drop_down_item.dart';

class DropDownMenuWithCheckboxDetailWidget extends StatefulWidget {
  const DropDownMenuWithCheckboxDetailWidget({
    super.key,
    this.width,
    required this.onItemSelect,
    required this.items,
    required this.itemBuilder,
    required this.fieldKey,
    required this.isAddRuleScreen,
  });

  final double? width;
  final Function(DropDownItem, bool) onItemSelect;
  final List<DropDownItem> items; // List of items
  final Widget Function(DropDownItem) itemBuilder; // Function to build item UI
  final FieldKey fieldKey;
  final bool isAddRuleScreen;

  @override
  _DropDownMenuWithCheckboxDetailWidgetState createState() =>
      _DropDownMenuWithCheckboxDetailWidgetState();
}

class _DropDownMenuWithCheckboxDetailWidgetState
    extends State<DropDownMenuWithCheckboxDetailWidget> {
  int? _hoveredIndex;
  final RuleDetailController controller = Get.find<RuleDetailController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double maxHeight =
        widget.items.length > 8 ? 300.0 : widget.items.length * 50.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        double dropdownWidth = widget.width ?? 200;
        if (widget.items.isNotEmpty) {
          final double maxItemWidth = widget.items
              .map((item) => _getItemWidth(item))
              .reduce((a, b) => a > b ? a : b);
          dropdownWidth =
              maxItemWidth > dropdownWidth ? maxItemWidth : dropdownWidth;
        }

        return Container(
          width: dropdownWidth,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 0,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: maxHeight,
            ),
            child: SingleChildScrollView(
              physics: widget.items.length > 10
                  ? const BouncingScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(widget.items.length, (index) {
                  final DropDownItem currentItem = widget.items[index];
                  return MouseRegion(
                    onEnter: (_) => _updateHoveredIndex(index),
                    onExit: (_) => _updateHoveredIndex(null),
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          color: _hoveredIndex == index
                              ? AppColors.grey96
                              : Colors.transparent,
                        ),
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        child: Row(
                          children: [
                            Obx(() {
                              bool isChecked = controller.isSelected(
                                  currentItem, widget.fieldKey);
                              return Checkbox(
                                activeColor: AppColors.cyanShade30,
                                value: isChecked,
                                onChanged: (bool? value) {
                                  if (value != null) {
                                    widget.onItemSelect(currentItem, value);
                                  }
                                },
                              );
                            }),
                            const SizedBox(width: 7),
                            Flexible(
                              child: widget.itemBuilder(
                                  currentItem), // No need to wrap this in Obx
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        );
      },
    );
  }

  double _getItemWidth(DropDownItem item) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: item.title, // Use the title or any other text property
        style: const TextStyle(fontSize: 14),
      ),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return textPainter.size.width + 14; // Adding padding to the width
  }

  void _updateHoveredIndex(int? index) {
    setState(() {
      _hoveredIndex = index;
    });
  }
}
