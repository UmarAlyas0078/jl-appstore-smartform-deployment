import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:direct_sale/presentation/widgets/button/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateInvoiceButton extends StatelessWidget {
  const CreateInvoiceButton({required this.onCreateInvoice, super.key});

  final VoidCallback onCreateInvoice;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 0.0),
      child: Row(
        children: [
          const Spacer(),
          PrimaryButton(
              title: LocaleKeys.txtCancel_txt_cancel.tr,
              height: 32.0,
              width: 80.0,
              fontSize: 14.0,
              fontWeight: FontWeightType.regular,
              color: AppColors.greyFEF,
              textColor: AppColors.todoDesc,
              radius: 4,
              onPressed: () {}),
          gapW8,
          PrimaryButton(
            title: LocaleKeys.addDirectSale_create_invoice.tr,
            height: 32.0,
            width: 117.0,
            fontSize: 14.0,
            fontWeight: FontWeightType.regular,
            color: AppColors.cyanShade30,
            textColor: AppColors.white,
            radius: 4,
            onPressed: onCreateInvoice,
          )
        ],
      ),
    );
  }
}
