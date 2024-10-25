import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/app/utils/country_code_picker/strings/id.dart';
import 'package:smart_form_deployment/presentation/custom_widget/custom_drop_down.dart';
import 'package:smart_form_deployment/presentation/model/drop_down_item.dart';

import '../../app/config/app_colors.dart';
import '../../app/config/app_enum.dart';
import '../add_rule/add_rule_controller.dart';
import 'app_text_builder.dart';
import 'overlay_manager.dart';

class TagSelectorWidget extends StatefulWidget {
  const TagSelectorWidget({super.key, required this.fieldKey});

  final FieldKey fieldKey;

  @override
  _TagSelectorWidgetState createState() => _TagSelectorWidgetState();
}

class _TagSelectorWidgetState extends State<TagSelectorWidget>
    with TickerProviderStateMixin {
  final AddRuleController controller = Get.find();

  final GlobalKey globalKey = GlobalKey();

  late AnimationController controllerTrade;
  late Animation<double> animationTrade;

  late AnimationController controllerJobType;
  late Animation<double> animationJobType;

  late AnimationController controllerAssetClass;
  late Animation<double> animationAssetClass;

  @override
  void initState() {
    super.initState();
    initAnimationState();
  }

  void _handleDropdownTap(
    GlobalKey dropdownKey,
    BuildContext context,
    RxBool dropdownIcon,
    FieldKey fieldKey,
  ) {
    dropdownIcon.value = !dropdownIcon.value;

    if (dropdownIcon.value) {
      controller.setOffAnotherDropDown(fieldKey);
      OverlayManager().overlayDropDownWidget.showOverlay(
            fieldKey: fieldKey,
            menu: MenuDropDown.multi,
            context: context,
            buttonKey: dropdownKey,
            items: controller.getDropdownList(fieldKey),
            onItemSelect: (selectedItem, isCheck) {
              onItemSelect(selectedItem, isCheck!, fieldKey);
              controller.getDropDownState(fieldKey).value = false;
            },
          );
    } else {
      OverlayManager().overlayDropDownWidget.removeOverlay();
    }
  }

  void selectTag(DropDownItem item) {
    if (controller.getSelectedTagsByKey(widget.fieldKey).contains(item)) {
      controller.getSelectedTagsByKey(widget.fieldKey).remove(item);
    } else {
      controller.getSelectedTagsByKey(widget.fieldKey).add(item);
    }
  }

  void onItemSelect(DropDownItem item, bool isChecked, FieldKey fieldKey) {
    if (isChecked) {
      switch (fieldKey) {
        case FieldKey.trade:
          controller.selectedTradeTags.add(item);
          controller.selectedTradeIDs.add(item.id.toString());
          break;
        case FieldKey.jobType:
          controller.selectedJobTypeTags.add(item);
          controller.selectedJobTypeIDs.add(item.id.toString());
          break;
        case FieldKey.asset:
          controller.selectedAssetClassTags.add(item);
          controller.selectedAssetClassIDs.add(item.id.toString());
          break;
        case FieldKey.customer:
          break;
        case FieldKey.site:
          break;
      }
    } else {
      switch (fieldKey) {
        case FieldKey.trade:
          controller.selectedTradeTags.removeWhere((tag) => tag.id == item.id);
          controller.selectedTradeIDs.remove(item.id.toString());
          break;
        case FieldKey.jobType:
          controller.selectedJobTypeTags
              .removeWhere((tag) => tag.id == item.id);
          controller.selectedJobTypeIDs.remove(item.id.toString());
          break;
        case FieldKey.asset:
          controller.selectedAssetClassTags
              .removeWhere((tag) => tag.id == item.id);
          controller.selectedAssetClassIDs.remove(item.id.toString());
          break;
        case FieldKey.customer:
          break;
        case FieldKey.site:
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    FieldKey key = widget.fieldKey;

    return Container(
      key: globalKey,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey90, width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() {
            final selectedTags = controller.getSelectedTagsByKey(key);
            if (selectedTags.isEmpty) {
              return const SizedBox.shrink();
            }

            return _buildChipsView(key);
          }),
          Row(
            children: [
              _buildTextField(key),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChipsView(FieldKey key) {
    return Visibility(
      visible: controller.getSelectedTagsByKey(key).isNotEmpty,
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: IntrinsicHeight(
          child: Wrap(
            spacing: 4.0,
            runSpacing: 2.0,
            children: controller.getSelectedTagsByKey(key).map((tag) {
              return Chip(
                label: Text(
                  tag.title,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: AppColors.oceanShade11,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(
                    color: AppColors.oceanShade11,
                    width: 0.5,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                deleteIcon: const Icon(Icons.clear, color: Colors.white),
                onDeleted: () => selectTag(tag),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Timer? _debounce;
  final Duration debounceDuration =
      const Duration(milliseconds: 300); // Set your debounce duration

  Widget _buildTextField(FieldKey key) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: TextField(
          style: AppTextBuilder.buildTextStyle(AppColors.black),
          cursorColor: Colors.black,
          controller: controller.getSearchController(key),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: 'Select options',
            suffixIcon: getAnimationBuilder(key),
          ),
          onTap: () {
            _handleDropdownTap(
              globalKey,
              context,
              controller.getDropDownState(key),
              key,
            );
          },
          onChanged: (value) {
            if (_debounce?.isActive ?? false) _debounce!.cancel();
            _debounce = Timer(debounceDuration, () {
              setState(() {
                controller
                    .getTradesList(value); // Trigger your method after debounce
              });
            });
          },
        ),
      ),
    );
  }

  AnimatedBuilder getAnimationBuilder(FieldKey key) {
    return AnimatedBuilder(
      animation: getAnimation(key),
      builder: (context, child) {
        return Transform.rotate(
          angle: getAnimation(key).value * 2 * 3.14159,
          child: GestureDetector(
            onTap: () {
              _handleDropdownTap(
                globalKey,
                context,
                controller.getDropDownState(key),
                key,
              );
            },
            child: const Icon(
              Icons.arrow_drop_down,
              color: AppColors.black,
            ),
          ),
        );
      },
    );
  }

  // This is for animation icon drop down
  void initAnimationState() {
    controllerTrade = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    animationTrade =
        Tween<double>(begin: 0.0, end: 0.5).animate(CurvedAnimation(
      parent: controllerTrade,
      curve: Curves.easeInOut,
    ));

    controllerJobType = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    animationJobType =
        Tween<double>(begin: 0.0, end: 0.5).animate(CurvedAnimation(
      parent: controllerJobType,
      curve: Curves.easeInOut,
    ));

    controllerAssetClass = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    animationAssetClass =
        Tween<double>(begin: 0.0, end: 0.5).animate(CurvedAnimation(
      parent: controllerAssetClass,
      curve: Curves.easeInOut,
    ));

    controller.isDropdownTradeOpen.listen((isOpen) {
      if (isOpen) {
        controllerTrade.forward();
      } else {
        controllerTrade.reverse();
      }
    });

    controller.isDropdownJobTypeOpen.listen((isOpen) {
      if (isOpen) {
        controllerJobType.forward();
      } else {
        controllerJobType.reverse();
      }
    });

    controller.isAssetDropDownOpen.listen((isOpen) {
      if (isOpen) {
        controllerAssetClass.forward();
      } else {
        controllerAssetClass.reverse();
      }
    });
  }

  Animation<double> getAnimation(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      return animationTrade;
    } else if (fieldKey == FieldKey.jobType) {
      return animationJobType;
    } else {
      return animationAssetClass;
    }
  }
}
