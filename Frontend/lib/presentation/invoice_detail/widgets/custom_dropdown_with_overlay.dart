import 'package:direct_sale/app/services/app_get_view_stateful.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/invoice_detail/invoice_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/utils/sizes.dart';

class CustomDropdownWithOverlay
    extends GetStatefulWidget<InvoiceDetailController> {
  const CustomDropdownWithOverlay({
    super.key,
  });

  @override
  State<CustomDropdownWithOverlay> createState() =>
      _CustomDropdownWithOverlayState();
}

class _CustomDropdownWithOverlayState extends State<CustomDropdownWithOverlay> {
  final LayerLink _layerLink = LayerLink();

  @override
  void dispose() {
    if (widget.controller.nominalCodeOverlayEntry != null) {
      widget.controller.nominalCodeOverlayEntry?.remove();
      widget.controller.nominalCodeOverlayEntry = null;
      widget.controller.isNominalCodeDropdownOpen = false;
    }
    super.dispose();
  }

  OverlayEntry _createOverlayEntry() {
    RenderBox renderBox = context.findRenderObject() as RenderBox;
    var size = renderBox.size;
    const double leftMargin = 24.0;
    const double rightMargin = 24.0;
    // Adjusted width considering the margins
    final double adjustedWidth = size.width - leftMargin - rightMargin;

    return OverlayEntry(
      builder: (context) => Positioned(
        width: adjustedWidth,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(24.0, size.height),
          child: Material(
            elevation: 4.0,
            child: Container(
              constraints: BoxConstraints(
                maxHeight: 260.0,
                maxWidth: adjustedWidth,
              ),
              child: ListView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                children: widget.controller.listNominalCodeEntity
                    .map((nominalCodeEntity) {
                  return ListTile(
                    title: Text(nominalCodeEntity.code),
                    // Display name or other properties
                    onTap: () {
                      setState(() {
                        widget.controller.selectedNominalCode.value =
                            nominalCodeEntity;
                      });
                      widget.controller.hideNominalCodeOverlay();
                    },
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _toggleDropdown() {
    if (widget.controller.isNominalCodeDropdownOpen) {
      widget.controller.nominalCodeOverlayEntry?.remove();
      widget.controller.isNominalCodeDropdownOpen = false;
    } else {
      widget.controller.nominalCodeOverlayEntry = _createOverlayEntry();
      Overlay.of(context).insert(widget.controller.nominalCodeOverlayEntry!);
      widget.controller.isNominalCodeDropdownOpen = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleDropdown,
      child: Stack(
        children: [
          CompositedTransformTarget(
            link: _layerLink,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24.0),
              padding: const EdgeInsets.only(
                  left: 12.0, right: 9.0, top: 8.0, bottom: 8.0),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.black0E0),
                borderRadius: BorderRadius.circular(4.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      widget.controller.selectedNominalCode.value?.code ??
                          LocaleKeys
                              .txtSelectNominalCode_txt_select_nominal_code.tr,
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                  Container(
                    height: 24, // Height of the line
                    width: 1, // Width of the line
                    color: Colors.grey, // Color of the line
                  ),
                  gapH8, // Spacing between line and icon
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
