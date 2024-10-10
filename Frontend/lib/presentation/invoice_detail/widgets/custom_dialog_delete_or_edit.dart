import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/invoice_detail/invoice_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../widgets/app_text.dart';
import '../../widgets/button/border_button.dart';
import '../../widgets/textfield/form_textfield.dart';
import '../../widgets/textfield/primary_textfield.dart';
import 'custom_radio_button.dart';

class CustomDialogDeleteOrEdit extends StatefulWidget {
  const CustomDialogDeleteOrEdit({
    required this.title,
    required this.content,
    required this.customerName,
    required this.customerAddress,
    required this.siteName,
    required this.siteAddress,
    required this.onConfirm,
    this.selectedValue = 'Customer',
    required this.onCancel,
    this.isDeleteOrEdit = false,
    required this.nameTextEditingController,
    required this.addressTextEditingController,
    required this.areaTextEditingController,
    required this.cityTextEditingController,
    required this.countyStateTextEditingController,
    required this.zipCodeTextEditingController,
    super.key,
  });

  /// Controller for the dialog
  final TextEditingController nameTextEditingController;
  final TextEditingController addressTextEditingController;
  final TextEditingController areaTextEditingController;
  final TextEditingController cityTextEditingController;
  final TextEditingController countyStateTextEditingController;
  final TextEditingController zipCodeTextEditingController;

  final String title;
  final String customerName;
  final String customerAddress;
  final String siteName;
  final String siteAddress;
  final String content;
  final bool isDeleteOrEdit;
  final String selectedValue;
  final Function(String) onConfirm;
  final VoidCallback onCancel;

  @override
  State<CustomDialogDeleteOrEdit> createState() =>
      _CustomDialogDeleteOrEditState();
}

class _CustomDialogDeleteOrEditState extends State<CustomDialogDeleteOrEdit> {
  late String _selectedValue;

  var nameValidationState = RxBool(false);
  var zipCodeValidationState = RxBool(false);

  @override
  void initState() {
    if (widget.isDeleteOrEdit) {
      _selectedValue = '';
    } else {
      _selectedValue = widget.selectedValue;
    }
    super.initState();
  }

  Future<bool> validateInvoiceAddress() async {
    // Initialize form validity
    bool isFormValid = true;

    // Retrieve trimmed text values
    final name = widget.nameTextEditingController.text.trim();
    final zipCode = widget.zipCodeTextEditingController.text.trim();

    // Check for invalid inputs
    final isNameInvalid = name.isEmpty;
    final isZipCodeInvalid = zipCode.isEmpty;

    // Update form validity
    isFormValid = !isNameInvalid && !isZipCodeInvalid;

    // Update validation states
    setState(() {
      nameValidationState.value = isNameInvalid;
      zipCodeValidationState.value = isZipCodeInvalid;
    });

    return isFormValid;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: SizedBox(
        width: 600.0,
        child: SingleChildScrollView(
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
                      widget.title.tr,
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
              if (!widget.isDeleteOrEdit) ...{
                Row(
                  children: <Widget>[
                    gapW24,
                    CustomRadioButton<String>(
                      value: 'Customer',
                      groupValue: _selectedValue,
                      label: LocaleKeys.addDirectSale_customer.tr,
                      onChanged: (value) {
                        setState(() {
                          _selectedValue = value!;
                        });
                      },
                    ),
                    gapW24,
                    CustomRadioButton<String>(
                      value: 'Site',
                      groupValue: _selectedValue,
                      label: LocaleKeys.addDirectSale_site.tr,
                      onChanged: (value) {
                        setState(() {
                          _selectedValue = value!;
                        });
                      },
                    ),
                    gapW24,
                    CustomRadioButton<String>(
                      value: 'Other',
                      groupValue: _selectedValue,
                      label: LocaleKeys.txtOther_txt_other.tr,
                      onChanged: (value) {
                        setState(() {
                          _selectedValue = value!;
                        });
                      },
                    ),
                  ],
                ),
              },
              if (_selectedValue == 'Other') ...{
                gapH24,
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: <Widget>[
                      FormTextField(
                        titleText: LocaleKeys.txtName_txt_name.tr,
                        textInputType: TextInputType.text,
                        isRequired: true,
                        controller: widget.nameTextEditingController,
                        invalidText:
                            LocaleKeys.txtNameRequired_txt_name_required.tr,
                        hintText: LocaleKeys
                            .txtEnterYourValue_txt_enter_your_value.tr,
                        isInvalid: nameValidationState.value,
                        onChanged: (accountNumber) {},
                      ),
                      gapH12,
                      FormTextField(
                        titleText: LocaleKeys.txtAddress_txt_address.tr,
                        textInputType: TextInputType.text,
                        hintText:
                            LocaleKeys.txtCompanyAddress_txt_company_address.tr,
                        controller: widget.addressTextEditingController,
                        onChanged: (accountNumber) {},
                      ),
                      gapH8,
                      PrimaryTextField(
                        textInputType: TextInputType.text,
                        hintText: LocaleKeys.txtArea_txt_area.tr,
                        height: 32.0,
                        contentPadding:
                            const EdgeInsets.all(14.0).copyWith(top: 11.0),
                        controller: widget.areaTextEditingController,
                        onChanged: (accountNumber) {},
                      ),
                      gapH8,
                      PrimaryTextField(
                        textInputType: TextInputType.text,
                        hintText: LocaleKeys.txtCity_txt_city.tr,
                        height: 32.0,
                        contentPadding:
                            const EdgeInsets.all(14.0).copyWith(top: 11.0),
                        controller: widget.cityTextEditingController,
                        onChanged: (accountNumber) {},
                      ),
                      gapH8,
                      PrimaryTextField(
                        textInputType: TextInputType.text,
                        hintText:
                            LocaleKeys.txtCountyRegion_txt_county_region.tr,
                        height: 32.0,
                        contentPadding:
                            const EdgeInsets.all(14.0).copyWith(top: 11.0),
                        controller: widget.countyStateTextEditingController,
                        onChanged: (accountNumber) {},
                      ),
                      gapH12,
                      FormTextField(
                        titleText: LocaleKeys.txtZipCode_txt_zip_code.tr,
                        textInputType: TextInputType.number,
                        isRequired: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          AccountNumberFormatter(
                              withSpaces: false, maxLength: 50),
                        ],
                        invalidText: LocaleKeys
                            .txtZipCodeRequired_txt_zip_code_required.tr,
                        isInvalid: zipCodeValidationState.value,
                        controller: widget.zipCodeTextEditingController,
                        hintText: LocaleKeys
                            .txtEnterYourValue_txt_enter_your_value.tr,
                        onChanged: (accountNumber) {},
                      ),
                    ],
                  ),
                ),
              } else if (_selectedValue == 'Site') ...{
                Container(
                  margin: const EdgeInsets.all(24.0),
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          AppText.body(
                            '${LocaleKeys.txtName_txt_name.tr}:',
                            color: AppColors.todoTitle,
                            fontWeight: FontWeightType.semiBold,
                            fontSize: 13.0,
                          ),
                          gapW8,
                          AppText.body(
                            widget.siteName.tr,
                            color: AppColors.todoTitle,
                            fontWeight: FontWeightType.regular,
                            fontSize: 13.0,
                          ),
                        ],
                      ),
                      gapH8,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          AppText.body(
                            '${LocaleKeys.txtAddress_txt_address.tr}:',
                            color: AppColors.todoTitle,
                            fontWeight: FontWeightType.semiBold,
                            fontSize: 13.0,
                          ),
                          gapW8,
                          Expanded(
                            child: AppText.body(
                              widget.siteAddress.tr,
                              color: AppColors.todoTitle,
                              fontWeight: FontWeightType.regular,
                              fontSize: 13.0,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              } else if (_selectedValue == 'Customer') ...{
                /// Address details
                Container(
                  margin: const EdgeInsets.all(24.0),
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          AppText.body(
                            '${LocaleKeys.txtName_txt_name.tr}:',
                            color: AppColors.todoTitle,
                            fontWeight: FontWeightType.semiBold,
                            fontSize: 13.0,
                          ),
                          gapW8,
                          AppText.body(
                            widget.customerName.tr,
                            color: AppColors.todoTitle,
                            fontWeight: FontWeightType.regular,
                            fontSize: 13.0,
                          ),
                        ],
                      ),
                      gapH8,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          AppText.body(
                            '${LocaleKeys.txtAddress_txt_address.tr}:',
                            color: AppColors.todoTitle,
                            fontWeight: FontWeightType.semiBold,
                            fontSize: 13.0,
                          ),
                          gapW8,
                          Expanded(
                            child: AppText.body(
                              widget.customerAddress.tr,
                              color: AppColors.todoTitle,
                              fontWeight: FontWeightType.regular,
                              fontSize: 13.0,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              } else ...{
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: AppText.primary(
                    LocaleKeys
                        .txtDeleteInvoiceMessage_txt_delete_invoice_message.tr,
                    fontSize: 13.0,
                    fontWeight: FontWeightType.regular,
                    color: AppColors.todoTitle,
                  ),
                )
              },
              gapH36,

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
                        widget.onCancel();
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
                      title: widget.isDeleteOrEdit
                          ? LocaleKeys.txtDelete_txt_delete.tr
                          : LocaleKeys.txtConfirm_txt_confirm.tr,
                      fontSize: 14.0,
                      color: widget.isDeleteOrEdit
                          ? AppColors.red
                          : AppColors.green9A5,
                      fontWeight: FontWeightType.regular,
                      textColor: AppColors.grey96,
                      onPressed: () async {
                        if (widget.isDeleteOrEdit) {
                          return widget.onConfirm(_selectedValue);
                        } else {
                          if (_selectedValue == 'Other') {
                            if (await validateInvoiceAddress()) {
                              widget.onConfirm(_selectedValue);
                            }
                          } else {
                            widget.onConfirm(_selectedValue);
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
              gapH12,
            ],
          ),
        ),
      ),
    );
  }
}
