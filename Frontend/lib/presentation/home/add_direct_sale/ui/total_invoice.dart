import 'package:direct_sale/app/services/app_get_view_stateful.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';

import '../controllers/add_direct_sale_controller.dart';

class TotalInvoice extends GetStatefulWidget<AddDirectSaleController> {
  const TotalInvoice({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TotalInvoiceState();
  }
}

class _TotalInvoiceState extends State<TotalInvoice> {
  @override
  Widget build(BuildContext context) {
    // Helper method to build row items
    Widget buildRow(String label, RxDouble value, FontWeightType fontWeight) {
      return SizedBox(
        height: 20.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            AppText.primary(
              label,
              fontSize: 13.0,
              fontWeight: FontWeightType.semiBold,
              color: AppColors.grey30,
            ),
            Obx(
              () => AppText.primary(
                "£${value.toStringAsFixed(2)}",
                fontSize: 13.0,
                fontWeight: fontWeight,
                color: AppColors.grey30,
              ),
            ),
          ],
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(child: Container()), // Placeholder
        Expanded(child: Container()), // Placeholder
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: AppColors.greyFEF,
              borderRadius: BorderRadius.circular(8),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 0.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  height: 24.0,
                  child: AppText.primary(
                    LocaleKeys.txtTotal_txt_total.tr,
                    fontSize: 16.0,
                    fontWeight: FontWeightType.semiBold,
                  ),
                ),
                const Divider(
                  color: AppColors.greyCCC,
                  thickness: 1,
                ),
                gapH12,
                buildRow(LocaleKeys.txtTotalCost_txt_totals.tr,
                    widget.controller.totalCost, FontWeightType.regular),
                gapH8,
                buildRow(LocaleKeys.txtTotalSell_txt_totals.tr,
                    widget.controller.totalSell, FontWeightType.regular),
                gapH8,
                buildRow(LocaleKeys.txtDiscount_txt_discount.tr,
                    widget.controller.totalDiscount, FontWeightType.regular),
                gapH8,
                buildRow(LocaleKeys.txtVatAmount_txt_vat_amount.tr,
                    widget.controller.totalVatAmount, FontWeightType.regular),
                gapH8,
                buildRow(
                    LocaleKeys.txtTotalIncludingVat_txt_total_including_vat.tr,
                    widget.controller.totalIncludingVAT,
                    FontWeightType.semiBold),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
