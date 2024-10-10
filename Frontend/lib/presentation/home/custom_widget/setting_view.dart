import 'package:direct_sale/app/config/app_icon.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/all_sale/all_sale_controller.dart';
import 'package:direct_sale/presentation/home/all_sale/invoice_columns.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/config/app_constant.dart';
import '../../widgets/app_text.dart';
import '../../widgets/button/primary_button.dart';

class SettingView extends GetView<AllSaleController> {
  SettingView(this.onChangeList, {super.key});

  final void Function() onChangeList; // Updated callback
  final GlobalKey _widgetKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _widgetKey,
      child: IconButton(
        onPressed: () {
          // This will get the render of parent view, pass offset to dialog
          RenderBox renderBox =
              _widgetKey.currentContext?.findRenderObject() as RenderBox;
          final Offset widgetOffset = renderBox.localToGlobal(Offset.zero);
          final Size widgetSize = renderBox.size;

          // Calculate the position below the widget
          final Offset dialogPosition =
              widgetOffset + Offset(0, widgetSize.height);
          showSettingDialog(context, dialogPosition);
        },
        icon: const Icon(
          Icons.settings,
          size: 20,
        ),
        splashRadius: 20.0,
      ),
    );
  }

  void showSettingDialog(BuildContext context, Offset position) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Stack(
          children: <Widget>[
            Positioned(
              left: position.dx - 280,
              top: position.dy,
              child: Material(
                color: Colors.transparent,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4.0),
                  // Adjust radius as needed
                  child: Container(
                    color: AppColors.white,
                    child: _buildDialogContent(context),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 410,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 12, left: 12, right: 12, bottom: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppText.primary(
                  LocaleKeys.customizedTableColumns_customized_table_columns.tr,
                  fontSize: 13.0,
                  fontWeight: FontWeightType.bold,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                gapH5,
                AppText.primary(
                  LocaleKeys
                      .settingViewInstructions_setting_view_instructions.tr,
                  fontSize: 13.0,
                  color: AppColors.grey777,
                ),
              ],
            ),
          ),
          const Divider(
            color: AppColors.grey95,
            thickness: 1.0,
          ),
          Expanded(
            child: Obx(
              () => ReorderableListView(
                buildDefaultDragHandles: false,
                children: controller.columnsVisibility.map((column) {
                  return Container(
                    key: Key(column.key),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      // Distribute space evenly
                      children: [
                        Expanded(child: _checkBox(column)),
                        const SizedBox(width: 8),
                        ReorderableDragStartListener(
                          index: controller.columnsVisibility.indexOf(column),
                          child: AppIcon.iconDrag.widget(),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onReorder: (int oldIndex, int newIndex) {
                  if (oldIndex < newIndex) newIndex -= 1;
                  final InvoiceColumn item =
                      controller.columnsVisibility.removeAt(oldIndex);
                  controller.columnsVisibility.insert(newIndex, item);
                },
              ),
            ),
          ),
          const Divider(
            color: AppColors.grey95,
            thickness: 1.0,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0, bottom: 8.0),
            child: PrimaryButton(
              width: 129.0,
              height: 32.0,
              title: LocaleKeys.resetToDefault_reset_to_default.tr,
              fontSize: 14,
              color: AppColors.grey90,
              textColor: AppColors.black333,
              fontWeight: FontWeightType.regular,
              onPressed: controller.resetColumns,
            ),
          ),
        ],
      ),
    );
  }

  Widget _checkBox(InvoiceColumn column) {
    return Obx(() => Row(
          children: <Widget>[
            SizedBox(
              width: 20,
              height: 20,
              child: Checkbox(
                activeColor: AppColors.cyanShade30,
                value: column.isChecked.value, // Bind to RxBool
                onChanged: column.key ==
                        ConstantsAllSaleColumnKey
                            .invoiceNumber // Disable checkbox for the first item
                    ? null
                    : (value) async {
                        column.isChecked.value = value!;
                        onChangeList();
                      },
              ),
            ),
            const SizedBox(width: 8),
            AppText.primary(
              column.name.tr,
              color: column.key == ConstantsAllSaleColumnKey.invoiceNumber
                  ? Colors.grey
                  : Colors.black, // Change text color for first item
            ),
          ],
        ));
  }
}
