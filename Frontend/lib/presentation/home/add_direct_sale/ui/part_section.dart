import 'package:direct_sale/app/services/app_get_view_stateful.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/model/part.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/ui/add_part_header.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/ui/part_item.dart';
import 'package:direct_sale/presentation/widgets/button/left_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/config/app_colors.dart';
import '../../../../app/config/app_icon.dart';
import '../../../widgets/app_text.dart';
import '../controllers/add_direct_sale_controller.dart';
import '../widget/overlay_manager.dart';
import 'add_part_form.dart';

class PartSection extends GetStatefulWidget<AddDirectSaleController> {
  const PartSection({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PartSectionState();
  }
}

class _PartSectionState extends State<PartSection> {
  bool showPartLibraryRow = false;

  int? _expandedIndex; // Track the currently expanded index

  void _toggleExpand(int index, Part partItem) async {
    // If we're collapsing the currently expanded item
    if (_expandedIndex == index) {
      Part selectedPart = partItem;
      // Validate the selected part item before collapsing
      final validationErrors =
          await widget.controller.validatePartItem(selectedPart, 'edit');
      if (validationErrors != null) {
        return; // Return if validation failed
      }
      setState(() {
        _expandedIndex = null; // Collapse the item
      });
      widget.controller.updatePart(selectedPart, index); // Update the part if needed
    } else {
      // Expand the new item
      setState(() {
        widget.controller.editPartsLibraryId.value =
            partItem.partLibraryEntity?.id.toString() ?? '';
        _expandedIndex = index;
      });
    }
    widget.controller.showPartNameField.value = false;
    widget.controller.showPartName.value = true;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            SizedBox(
              width: 24.0,
              height: 24.0,
              child: AppIcon.iconPart.widget(),
            ),
            gapW8,
            AppText.body(
              LocaleKeys.addDirectSale_part_list.tr,
              fontSize: 20.0,
              fontWeight: FontWeightType.bold,
            ),
          ],
        ),
        gapH12,
        Obx(() {
          return ListView.separated(
            shrinkWrap: true,
            // Makes the ListView take only the space it needs
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.controller.partsList.length,
            itemBuilder: (context, index) {
              Part currentPart = widget.controller.partsList[index];
              return PartItem(
                part: currentPart,
                currentIndex: index,
                onDelete: () {
                  widget.controller.deletePart(index);
                },
                isExpanded: _expandedIndex == index,
                onToggle: () => _toggleExpand(index, currentPart),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return gapH12;
            },
          );
        }),
        gapH12,
        Container(
            decoration: BoxDecoration(
              color: Colors.white, // Background color
              border: Border.all(
                color: AppColors.grey90, // Border color
                width: 1, // Border width
              ),
              borderRadius:
                  BorderRadius.circular(8), // Border radius (optional)
            ),
            padding: const EdgeInsets.only(
                left: 24.0, top: 12.0, right: 24.0, bottom: 16.0),
            child: Column(
              children: <Widget>[
                AddPartHeader(
                  deleteIconColor: AppColors.grey90,
                  onSwitchChanged: (bool value) {
                    widget.controller.addUsePartFromLibrarySwitchStatus.value =
                        value;
                  },
                  partName: LocaleKeys.addDirectSale_part.tr,
                ),
                gapH16,
                const AddPartForm(
                  switchedState: true,
                ),
              ],
            )),
        gapH12,
        SizedBox(
            width: 105.0,
            child: LeftIconButton(
              height: 32.0,
              icon: Icons.add,
              title: LocaleKeys.addDirectSale_add_part.tr,
              fontSize: 14.0,
              color: AppColors.cyanShade30,
              textColor: AppColors.grey96,
              iconColor: AppColors.grey96,
              onPressed: () async {
                OverlayManager().overlayDropDownWidget.removeOverlay();
                widget.controller.addPart();
              },
            )),
      ],
    );
  }
}
