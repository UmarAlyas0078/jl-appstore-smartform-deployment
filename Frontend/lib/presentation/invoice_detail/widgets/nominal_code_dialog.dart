import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/invoice_detail/invoice_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/services/app_get_view_stateful.dart';
import '../../widgets/app_text.dart';
import '../../widgets/button/border_button.dart';
import 'custom_dropdown_with_overlay.dart';

class NominalCodeDialog extends GetStatefulWidget<InvoiceDetailController> {
  const NominalCodeDialog({
    super.key,
  });

  @override
  State<NominalCodeDialog> createState() => _NominalCodeDialogState();
}

class _NominalCodeDialogState extends State<NominalCodeDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: SizedBox(
        width: 600.0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.only(
                  left: 24.0, right: 24.0, top: 8.0, bottom: 8.0),
              child: Row(
                children: <Widget>[
                  AppText.regular(
                    LocaleKeys.txtEditInvoiceLine_txt_edit_invoice_line.tr,
                    fontSize: 20.0,
                    fontWeight: FontWeightType.bold,
                    color: AppColors.black333,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: AppColors.grey77,
                    ),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),
            Container(
              height: 1.0,
              color: AppColors.greyCCC,
            ),
            gapH24,
            Container(
              margin: const EdgeInsets.only(left: 24.0),
              child: AppText.regular(
                LocaleKeys.txtNominalCode_txt_nominal_code.tr,
                fontSize: 13.0,
                fontWeight: FontWeightType.semiBold,
                color: AppColors.todoTitle,
              ),
            ),
            gapH4,
            const CustomDropdownWithOverlay(),
            gapH24,

            /// select invoice address confirmation and cancellation
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                SizedBox(
                  width: 80.0,
                  height: 32.0,
                  child: BorderButton(
                    borderColor: AppColors.white,
                    title: LocaleKeys.txtCancel_txt_cancel.tr,
                    textColor: AppColors.black333,
                    color: AppColors.greyFEF,
                    fontWeight: FontWeightType.regular,
                    fontSize: 14.0,
                    onPressed: () {
                      Get.back();
                    },
                  ),
                ),
                gapW8,
                Container(
                  margin: const EdgeInsets.only(right: 24.0),
                  width: 80.0,
                  height: 32.0,
                  child: BorderButton(
                    borderColor: AppColors.white,
                    title: LocaleKeys.txtSave_txt_save.tr,
                    fontSize: 14.0,
                    color: AppColors.green9A5,
                    fontWeight: FontWeightType.regular,
                    textColor: AppColors.grey96,
                    onPressed: () async {
                      Get.back();
                      widget.controller.onUpdateNominalCode();
                    },
                  ),
                ),
              ],
            ),
            gapH12,
          ],
        ),
      ),
    );
  }
}
