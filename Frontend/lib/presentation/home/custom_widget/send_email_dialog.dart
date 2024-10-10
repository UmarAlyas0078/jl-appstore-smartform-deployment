import 'package:direct_sale/app/utils/app_extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/config/app_icon.dart';
import '../../../app/utils/sizes.dart';
import '../../widgets/app_text.dart';
import '../../widgets/button/primary_button.dart';
import 'email_input.dart';

class SendEmailParam {
  final String? invoiceId;
  final String? customerName;
  final DateTime? dateRaised;
  final String? invoiceNumber;
  final double? totalExcludeVAT;
  final String? companyName;
  final String? contactEmail;
  final String? sender;

  SendEmailParam({
    required this.invoiceId,
    required this.totalExcludeVAT,
    required this.invoiceNumber,
    required this.customerName,
    required this.dateRaised,
    required this.companyName,
    required this.contactEmail,
    required this.sender,
  });
}

class SendEmailDialog extends StatefulWidget {
  const SendEmailDialog({
    super.key,
    required this.sendEmailParam,
    required this.onAddEmails,
    required this.onSendEmail,
  });

  final Function(List<String>) onAddEmails;
  final VoidCallback onSendEmail;
  //final AllInvoiceEntity invoice;
  final SendEmailParam sendEmailParam;

  @override
  State<SendEmailDialog> createState() => _SendEmailDialogState();
}

class _SendEmailDialogState extends State<SendEmailDialog> {
  bool _isValidated = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        height: 776,
        width: 600,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              /// Header

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText.h4(
                    'Email',
                    fontWeight: FontWeightType.bold,
                  ),
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(
                      Icons.close,
                      size: 24,
                      color: AppColors.grey77,
                    ),
                  ),
                ],
              ),
              gapH12,
              const Divider(
                height: 1,
              ),
              gapH20,

              /// Email to
              EmailInputWithSuggestions(
                onAddEmails: (emails) {
                  widget.onAddEmails(emails);
                  setState(() {
                    _isValidated = emails.isNotEmpty;
                  });
                },
              ),

              /// Subject
              gapH14,
              AppText.primary('Subject',
                  color: AppColors.todoTitle, fontSize: 13.0, fontWeight: FontWeightType.semiBold),
              gapH2,
              Container(
                decoration: BoxDecoration(
                    color: AppColors.greyFEF,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(width: 1, color: AppColors.black0E0)),
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                width: double.infinity,
                child: AppText.body_2('Invoice from ${widget.sendEmailParam.companyName}'),
              ),

              /// Body
              gapH14,
              AppText.primary('Body',
                  color: AppColors.todoTitle, fontSize: 13.0, fontWeight: FontWeightType.semiBold),
              gapH2,
              Container(
                decoration: BoxDecoration(
                    color: AppColors.greyFEF,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(width: 1, color: AppColors.black0E0)),
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.body_2('Dear ${widget.sendEmailParam.customerName}, '),
                    gapH18,
                    AppText.body_2(
                        'Please find your invoice attached for the recent Direct Sale on ${widget.sendEmailParam.dateRaised?.toPdfDate()}.'),
                    gapH2,
                    AppText.body_2('Invoice Number: ${widget.sendEmailParam.invoiceNumber}'),
                    gapH2,
                    AppText.body_2('Total Amount: ${widget.sendEmailParam.totalExcludeVAT} £'),
                    gapH2,
                    AppText.body_2(
                        'If you have any questions, feel free to contact us at ${widget.sendEmailParam.contactEmail}.'),
                    gapH18,
                    AppText.body_2('Thank you for your business.'),
                    gapH2,
                    AppText.body_2('Best regards,'),
                    gapH18,
                    AppText.body_2(widget.sendEmailParam.sender ?? ''),
                    gapH2,
                    AppText.body_2(widget.sendEmailParam.companyName ?? ''),
                    gapH62,
                  ],
                ),
              ),

              /// Attachment
              gapH12,
              AppText.primary('Attachments',
                  color: AppColors.todoTitle, fontSize: 13.0, fontWeight: FontWeightType.semiBold),
              gapH12,
              Row(
                children: [
                  AppIcon.icPdf.widget(width: 24, height: 24),
                  gapW8,
                  AppText.primary('Invoice ${widget.sendEmailParam.invoiceNumber}.pdf'),
                ],
              ),

              /// Button
              gapH32,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  PrimaryButton(
                    title: 'Cancel',
                    onPressed: () {
                      Get.back();
                    },
                    width: 80,
                    height: 32,
                    fontSize: 14,
                    fontWeight: FontWeightType.regular,
                    color: AppColors.greyFEF,
                    textColor: AppColors.black333,
                  ),
                  const SizedBox(width: 12),
                  PrimaryButton(
                    title: 'Send',
                    onPressed: _isValidated ? widget.onSendEmail : () {},
                    color: _isValidated ? AppColors.green9A5 : AppColors.greyFEF,
                    textColor: _isValidated ? AppColors.white : AppColors.disableColor,
                    fontSize: 14,
                    fontWeight: FontWeightType.regular,
                    width: 80,
                    height: 32,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
