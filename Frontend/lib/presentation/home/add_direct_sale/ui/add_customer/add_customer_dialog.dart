import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/controllers/add_direct_sale_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';

import '../../../../../app/config/app_colors.dart';
import '../../../../../app/utils/country_code_picker/country.dart';
import '../../../../../app/utils/country_code_picker/country_codes.dart';
import '../../../../../app/utils/util.dart';
import '../../../../../domain/entity/customer_tags_entity.dart';
import '../../../../widgets/app_text.dart';
import '../../../../widgets/button/border_button.dart';
import '../../../../widgets/textfield/primary_textfield.dart';
import '../../../../widgets/textfield/search_select_textfield.dart';
import '../../model/drop_down_item.dart';
import '../../widget/form_field_text.dart';

class AddCustomerDialog extends GetView<AddDirectSaleController> {
  const AddCustomerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        child: SizedBox(
          width: Get.width * 0.75,
          child: SingleChildScrollView(
            controller: controller.scrollController,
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
                        LocaleKeys.txtAddCustomer_txt_add_customer.tr,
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
                        onPressed: () {
                          controller.resetCreateSite();
                          Get.back();
                        },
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
                  margin: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText.regular(
                              LocaleKeys
                                  .txtCustomerDetails_txt_customer_details.tr,
                              fontSize: 16.0,
                              fontWeight: FontWeightType.semiBold,
                              color: AppColors.black333,
                            ),
                            gapH16,
                            TypeAheadField<DropDownItem>(
                              debounceDuration:
                                  const Duration(microseconds: 200),
                              suggestionsCallback: (search) {
                                controller.makeSuggestion(search);
                                return controller.addressDropDownItems;
                              },
                              controller:
                                  controller.findAddressTextEditingController,
                              builder:
                                  (context, textEditingController, focusNode) {
                                return findAddressField(
                                    focusNode, textEditingController);
                              },
                              itemBuilder: (context, city) {
                                return ListTile(
                                  title: Text(city.title),
                                  subtitle: Text(city.subtitle.toString()),
                                );
                              },
                              onSelected: (address) {
                                controller.updateSelectedAddress(address);
                              },
                            ),
                            gapH12,
                            FormFieldText(
                              controller: controller.siteNameTextEditingController,
                              titleText: LocaleKeys.txtCustomerName_txt_customer_name.tr,
                              isRequired: true,
                              hintText: LocaleKeys.common_enter_your_value.tr,
                              invalidText: controller.errorMessages['errorMessages'] ?? '',
                              isInvalid: controller.isInvalidFields['customerName'] ?? false,
                              onChangeForm: (p0) {},
                            ),
                            gapH12,
                            FormFieldText(
                              titleText: LocaleKeys.txtAddress_txt_address.tr,
                              textInputType: TextInputType.text,
                              isRequired: false,
                              controller:
                                  controller.addressTextEditingController,
                              hintText: LocaleKeys
                                  .txtCompanyNameBuildingStreetAddress_txt_company_name_building_street_address
                                  .tr,
                            ),
                            gapH8,
                            PrimaryTextField(
                              textInputType: TextInputType.text,
                              hintText: LocaleKeys.txtArea_txt_area.tr,
                              height: 32.0,
                              contentPadding: const EdgeInsets.all(14.0).copyWith(top: 11.0),
                              controller: controller.siteAreaTextEditingController,
                              onChanged: (accountNumber) {},
                            ),
                            gapH8,
                            PrimaryTextField(
                              textInputType: TextInputType.text,
                              hintText: LocaleKeys.txtCity_txt_city.tr,
                              height: 32.0,
                              controller: controller.cityTextEditingController,
                              contentPadding: const EdgeInsets.all(14.0)
                                  .copyWith(top: 11.0),
                              onChanged: (accountNumber) {},
                            ),
                            gapH8,
                            PrimaryTextField(
                              textInputType: TextInputType.text,
                              hintText: LocaleKeys
                                  .txtCountyRegion_txt_county_region.tr,
                              height: 32.0,
                              contentPadding: const EdgeInsets.all(14.0)
                                  .copyWith(top: 11.0),
                              controller:
                                  controller.countryTextEditingController,
                              onChanged: (accountNumber) {},
                            ),

                            /// Postcode
                            gapH12,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 6.0),
                                    child: FormFieldText(
                                      titleText: LocaleKeys
                                          .txtPostcode_txt_postcode.tr,
                                      textInputType: TextInputType.number,
                                      controller: controller
                                          .postCodeTextEditingController,
                                      invalidText: LocaleKeys
                                          .txtZipCodeRequired_txt_zip_code_required
                                          .tr,
                                      hintText: LocaleKeys
                                          .txtEnterYourValue_txt_enter_your_value
                                          .tr,
                                      onChangeForm: (accountNumber) {},
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  key: controller.buttonKey,
                                  child: Container(
                                      margin: const EdgeInsets.only(left: 6.0),
                                      child: FormFieldText(
                                        prefixIcon: GestureDetector(
                                          onTap: () {
                                            showTelephoneDialog();
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                margin: const EdgeInsets.only(
                                                    left: 12.0),
                                                width: 20.0,
                                                child: Text(controller
                                                    .defaultSelectedCountry
                                                    .value),
                                              ),
                                              const Icon(
                                                Icons.arrow_drop_down_outlined,
                                                color: AppColors.todoTitle,
                                              )
                                            ],
                                          ),
                                        ),
                                        isTelephone: true,
                                        titleText: LocaleKeys
                                            .txtTelephone_txt_telephone.tr,
                                        hintText: LocaleKeys
                                            .txtEnterYourValue_txt_enter_your_value
                                            .tr,
                                        controller: controller
                                            .telephoneTextEditingController,
                                        textInputType: TextInputType.number,
                                        onChangeForm: (p0) {},
                                      )),
                                ),
                              ],
                            ),

                            /// Customer Type
                            gapH12,
                            SearchSelectTextField(
                              key: controller.customerTypeKey,
                              titleText: LocaleKeys.txtCustomerType_txt_customer_type.tr,
                              titleFontSize: 13.0,
                              optionTextFontSize: 13.0,
                              hintText: LocaleKeys.txtSelectAnOption_txt_select_an_option.tr,
                              height: 32.0,
                              isAddedSpace: false,
                              contentPadding: const EdgeInsets.only(
                                  left: 12, top: 6, right: 36, bottom: 6),
                              onPressed: () async {
                                await controller.fetchCustomerTypeList();
                                showCustomerTypeDialog();
                              },
                              showCircularProgressIndicator:
                                  controller.showCustomerType.value,
                              controller:
                                  controller.customerTypeTextEditingController,
                            ),

                            /// Reference
                            gapH12,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 6.0),
                                    child: FormFieldText(
                                      titleText: LocaleKeys.txtReferenceNumber_txt_reference_number.tr,
                                      textInputType: TextInputType.number,
                                      invalidText: LocaleKeys.txtZipCodeRequired_txt_zip_code_required.tr,
                                      controller: controller.siteReferenceTextEditingController,
                                      hintText: LocaleKeys.txtEnterYourValue_txt_enter_your_value.tr,
                                      onChangeForm: (accountNumber) {},
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    margin: const EdgeInsets.only(left: 6.0),
                                    child: FormFieldText(
                                      titleText: LocaleKeys
                                          .txtAccountNumber_txt_account_number
                                          .tr,
                                      textInputType: TextInputType.number,
                                      invalidText: LocaleKeys
                                          .txtZipCodeRequired_txt_zip_code_required
                                          .tr,
                                      controller: controller
                                          .accountNumberTextEditingController,
                                      hintText: LocaleKeys
                                          .txtEnterYourValue_txt_enter_your_value
                                          .tr,
                                      onChangeForm: (accountNumber) {},
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            /// Selling rate
                            gapH12,
                            SearchSelectTextField(
                              key: controller.sellingRateTypeKey,
                              titleText: LocaleKeys.txtSellingRate_txt_selling_rate.tr,
                              titleFontSize: 13.0,
                              optionTextFontSize: 13.0,
                              hintText: LocaleKeys.txtSelectAnOption_txt_select_an_option.tr,
                              height: 32.0,
                              isAddedSpace: false,
                              contentPadding: const EdgeInsets.only(
                                  left: 12, top: 6, right: 36, bottom: 6),
                              onPressed: () async {
                                await controller.sellingRatesTypeList();
                                showSellingRateDialog();
                              },
                              showCircularProgressIndicator:
                                  controller.showSellingRateType.value,
                              controller:
                                  controller.sellingRateTextEditingController,
                            ),

                            gapH12,
                            SearchSelectTextField(
                              key: controller.accountManagerTypeKey,
                              titleText: LocaleKeys.txtAccountManager_txt_account_manager.tr,
                              titleFontSize: 13.0,
                              optionTextFontSize: 13.0,
                              isAddedSpace: false,
                              hintText: LocaleKeys.common_select_an_option.tr,
                              height: 32.0,
                              contentPadding: const EdgeInsets.only(
                                  left: 12, top: 6, right: 36, bottom: 6),
                              onPressed: () async {
                                await controller.getAccountManagerTypeList();
                                showAccountManagerDialog();
                              },
                              showCircularProgressIndicator: controller.showAccountManagerLoader.value,
                              controller: controller.customerAccountManagerTextEditingController,
                            ),

                            gapH12,
                            _customerTagsWidget(),
                          ],
                        ),
                      ),
                      gapW24,
                      Expanded(
                        flex: 2,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                border: Border.all(color: AppColors.black0E0),
                              ),
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText.regular(
                                    LocaleKeys
                                        .txtMainContact_txt_main_contact.tr,
                                    fontSize: 16.0,
                                    fontWeight: FontWeightType.semiBold,
                                    color: AppColors.black333,
                                  ),
                                  gapH12,
                                  FormFieldText(
                                    titleText: LocaleKeys
                                        .txtFirstName_txt_first_name.tr,
                                    textInputType: TextInputType.text,
                                    isRequired: false,
                                    controller: controller
                                        .firstNameTextEditingController,
                                    invalidText: LocaleKeys
                                        .txtNameRequired_txt_name_required.tr,
                                    hintText:
                                        LocaleKeys.common_enter_your_value.tr,
                                    onChangeForm: (accountNumber) {},
                                  ),
                                  gapH12,
                                  FormFieldText(
                                    titleText:
                                        LocaleKeys.txtLastName_txt_last_name.tr,
                                    textInputType: TextInputType.text,
                                    isRequired: false,
                                    controller: controller
                                        .lastNameTextEditingController,
                                    invalidText: LocaleKeys
                                        .txtNameRequired_txt_name_required.tr,
                                    hintText:
                                        LocaleKeys.common_enter_your_value.tr,
                                    onChangeForm: (accountNumber) {},
                                  ),
                                  gapH12,
                                  FormFieldText(
                                    key: controller.telephoneTypeKey,
                                    titleText: LocaleKeys
                                        .txtTelephone_txt_telephone.tr,
                                    textInputType: TextInputType.text,
                                    isRequired: false,
                                    prefixIcon: GestureDetector(
                                      onTap: () {
                                        showTelephoneMainContactDialog();
                                      },
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                left: 12.0),
                                            width: 20.0,
                                            child: Text(controller
                                                .defaultMainContactSelectedCountry
                                                .value),
                                          ),
                                          const Icon(
                                            Icons.arrow_drop_down_outlined,
                                            color: AppColors.todoTitle,
                                          )
                                        ],
                                      ),
                                    ),
                                    controller: controller
                                        .telephoneContactTextEditingController,
                                    invalidText: LocaleKeys
                                        .txtNameRequired_txt_name_required.tr,
                                    hintText:
                                        LocaleKeys.common_enter_your_value.tr,
                                    isTelephone: true,
                                    onChangeForm: (accountNumber) {},
                                  ),
                                  gapH12,
                                  FormFieldText(
                                    titleText: LocaleKeys
                                        .txtMainContactEmail_txt_main_contact_email
                                        .tr,
                                    textInputType: TextInputType.text,
                                    isRequired: false,
                                    controller:
                                        controller.emailTextEditingController,
                                    invalidText: LocaleKeys
                                        .txtNameRequired_txt_name_required.tr,
                                    hintText:
                                        LocaleKeys.common_enter_your_value.tr,
                                    onChangeForm: (accountNumber) {},
                                  ),
                                  gapH12,
                                  FormFieldText(
                                    titleText: LocaleKeys
                                        .txtJobPosition_txt_job_position.tr,
                                    textInputType: TextInputType.text,
                                    isRequired: false,
                                    controller: controller
                                        .jobPositionTextEditingController,
                                    invalidText: LocaleKeys
                                        .txtNameRequired_txt_name_required.tr,
                                    hintText:
                                        LocaleKeys.common_enter_your_value.tr,
                                    onChangeForm: (accountNumber) {},
                                  ),
                                ],
                              ),
                            ),
                            gapH24,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Checkbox(
                                  value: controller.autoGenerateSite.value,
                                  onChanged: (value) {
                                    controller.isAutoGenerateSite(value);
                                  },
                                  checkColor: AppColors.grey5F5,
                                  activeColor: AppColors.green9A5,
                                  side: const BorderSide(
                                      color: AppColors.green9A5),
                                  shape: const RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(2.0)),
                                  ),
                                ),
                                gapW4,
                                AppText.regular(
                                  LocaleKeys
                                      .txtAutoGenerateSiteForCustomer_txt_auto_generate_site_for_customer
                                      .tr,
                                  fontSize: 13.0,
                                  fontWeight: FontWeightType.regular,
                                  color: AppColors.todoTitle,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                /// drop down
                const SizedBox(height: 100.0,),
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
                          controller.resetCreateSite();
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
                          await controller.createCustomer(context);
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
      ),
    );
  }

  Widget findAddressField(
      FocusNode focusNode, TextEditingController textEditingController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(top: 5, bottom: 5),
          child: Text(
            LocaleKeys
                .txtFindAddressToPopulateFields_txt_find_address_to_populate_fields
                .tr,
            style: const TextStyle(
                color: AppColors.todoTitle,
                fontSize: 13.0,
                fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(
          height: 32.0,
          child: Obx(
            () => TextFormField(
              focusNode: focusNode,
              keyboardType: TextInputType.text,
              autofocus: false,
              controller: textEditingController,
              textAlignVertical: TextAlignVertical.center,
              textCapitalization: TextCapitalization.sentences,
              cursorColor: AppColors.blueCA,
              onChanged: (value) {
                if (value.isNotEmpty) {
                  controller.updateValue(true);
                } else {
                  controller.updateValue(false);
                }
              },
              style: const TextStyle(color: AppColors.todoTitle, fontSize: 13),
              decoration: InputDecoration(
                suffixIconConstraints: const BoxConstraints.tightFor(
                  width: 32.0,
                  height: 32.0,
                ),
                contentPadding: const EdgeInsets.all(14.0).copyWith(top: 11.0),
                alignLabelWithHint: true,
                filled: true,
                isDense: true,
                fillColor: AppColors.white,
                border: const OutlineInputBorder(),
                hintText: 'Company Name, Address, Postcode',
                suffixIcon: controller.suffixIconShow.value
                    ? _clearButton(textEditingController)
                    : null,
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xffE0E0E0),
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xff428BCA),
                  ),
                ),
                hintStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// customer type dialog.
  void showCustomerTypeDialog() {
    RenderBox renderBox = controller.customerTypeKey.currentContext!
        .findRenderObject() as RenderBox;
    Offset position = renderBox
        .localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth =
        size.width + 80; // Use the TextField's width for the dialog

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }

    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 200.0,
                    // padding: const EdgeInsets.all(4.0),
                    child: ListView(
                      children: [
                        ...controller.listOfCustomerTypeEntity.map((item) {
                          return ListTile(
                            title: Text(item.description ?? ''),
                            onTap: () {
                              controller.setCustomerType(item);
                              Get.back();
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  /// selling rate dialog.
  void showSellingRateDialog() {
    RenderBox renderBox = controller.sellingRateTypeKey.currentContext!
        .findRenderObject() as RenderBox;
    Offset position = renderBox
        .localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth =
        size.width + 80; // Use the TextField's width for the dialog

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 200.0,
                    child: ListView(
                      children: [
                        ...controller.sellingRatesTypeEntity
                            .map<Widget>((item) {
                          return ListTile(
                            title: Text(item.description ?? ''),
                            onTap: () {
                              controller.setSellingRateType(item);
                              Get.back();
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  /// account manager dialog.
  void showAccountManagerDialog() {
    RenderBox renderBox = controller.accountManagerTypeKey.currentContext!
        .findRenderObject() as RenderBox;
    Offset position = renderBox
        .localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth =
        size.width + 80; // Use the TextField's width for the dialog

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }

    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 200.0,
                    // padding: const EdgeInsets.all(4.0),
                    child: ListView(
                      children: [
                        ...controller.accountManagerTypeEntity
                            .map<Widget>((item) {
                          return ListTile(
                            title: Text(item.description ?? ''),
                            onTap: () {
                              controller.setCustomerAccountManager(item);
                              Get.back();
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  /// Tags type dialog.
  void showTagsTypeDialog() {
    RenderBox renderBox =
        controller.tagsTypeKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox
        .localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth =
        size.width + 80; // Use the TextField's width for the dialog

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: GetBuilder(
                init: controller,
                id: 'customer_tags_dialog',
                builder: (controller) {
                  return SizedBox(
                    width: dialogWidth,
                    child: Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: SizedBox(
                        width: dialogWidth,
                        height: 120.0,
                        child: ListView(
                          children: [
                            ...controller.customerTagsEntity
                                .map<Widget>((country) => _buildItemWidget(
                                      value: country,
                                      onCheckboxItemChanged: (item) {
                                        controller.onCheckboxItemChanged(item);
                                      },
                                    )),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  Widget _buildItemWidget({
    required CustomerTagsEntity value,
    required Function(CustomerTagsEntity) onCheckboxItemChanged,
  }) {
    return Material(
      color: AppColors.white,
      child: InkWell(
        onTap: () async {
          await HapticFeedback.lightImpact();
          onCheckboxItemChanged(value);
        },
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 15,
                horizontal: 20,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: Checkbox(
                      checkColor: AppColors.white,
                      activeColor: AppColors.green9A5,
                      side: WidgetStateBorderSide.resolveWith(
                        (states) => const BorderSide(
                          width: 1.0,
                          color: AppColors.greyCCC,
                        ),
                      ),
                      value: value.isSelected,
                      onChanged: (_) async {
                        await HapticFeedback.lightImpact();
                        onCheckboxItemChanged(value);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text('${value.title}')),
                ],
              ),
            ),
            Container(
              height: 1,
              color: AppColors.black0E0,
            ),
          ],
        ),
      ),
    );
  }

  /// Tags type dialog.
  void showTelephoneMainContactDialog() {
    RenderBox renderBox = controller.telephoneTypeKey.currentContext!
        .findRenderObject() as RenderBox;
    Offset position = renderBox
        .localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth =
        size.width + 80; // Use the TextField's width for the dialog

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.0;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    List<Country> countryList =
        countryCodes.map((country) => Country.from(json: country)).toList();
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 200.0,
                    // padding: const EdgeInsets.all(4.0),
                    child: ListView(
                      children: [
                        ...countryList.map<Widget>(
                            (country) => _listRowMainContact(country)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  /// telephone dialog
  void showTelephoneDialog() {
    RenderBox renderBox =
        controller.buttonKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox
        .localToGlobal(Offset.zero); // Get global position of the input field
    Size size = renderBox.size; // Get the size of the input field

    double screenWidth = Get.width;
    double dialogWidth =
        size.width + 74; // Use the TextField's width for the dialog

    double leftPosition = position.dx - (dialogWidth - size.width) / 2.3;

    // Prevent the dialog from going outside the screen width
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Adjust to fit within the screen bounds
    }
    List<Country> countryList =
        countryCodes.map((country) => Country.from(json: country)).toList();
    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: SizedBox(
                    width: dialogWidth,
                    height: 200.0,
                    // padding: const EdgeInsets.all(4.0),
                    child: ListView(
                      children: [
                        ...countryList
                            .map<Widget>((country) => _listRow(country)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      barrierDismissible: true,
    );
  }

  Widget _customerTagsWidget() {
    return GetBuilder(
      init: controller,
      id: 'customer_tags',
      builder: (controller) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.only(top: 5, bottom: 5),
              child: Row(
                children: <Widget>[
                  Text(
                    LocaleKeys.txtTags_txt_tags.tr,
                    style: const TextStyle(
                      color: Color(0xff333333),
                      fontWeight: FontWeight.w600,
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              key: controller.tagsTypeKey,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xffE0E0E0)),
                borderRadius: const BorderRadius.all(Radius.circular(4)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 1.0,
                      runSpacing: 1.0,
                      children: [
                        for (var tag in controller.customerTagsEntity
                            .where((tag) => tag.isSelected))
                          Container(
                            margin: const EdgeInsets.only(
                                left: 3.0, top: 2.0, bottom: 1.0),
                            child: Chip(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    4.0), // Adjust the radius as needed
                              ),
                              deleteIcon: const Icon(
                                Icons.close,
                                color: Color(0xff333333),
                                size: 14.0,
                              ),
                              onDeleted: () =>
                                  controller.onCheckboxItemChanged(tag),
                              label: Text(
                                tag.title ?? '',
                                style: const TextStyle(
                                  color: Color(0xff333333),
                                ),
                              ),
                            ),
                          ),
                        TextFormField(
                          controller: controller.tagsTypeTextEditingController,
                          textAlign: TextAlign.start,
                          onFieldSubmitted: (value) {
                            if (controller.tagsTypeTextEditingController.text
                                .isNotEmpty) {}
                          },
                          autofocus: false,
                          onTap: () async {
                            if(await controller.scrollToEnd()){
                              showTagsTypeDialog();
                            }
                          },
                          style: const TextStyle(
                              color: Color(0xff333333), fontSize: 12.0),
                          decoration: InputDecoration(
                            filled: false,
                            isDense: true,
                            hintText: LocaleKeys.common_select_an_option.tr,
                            contentPadding: const EdgeInsets.only(
                                left: 10, top: 13.0, bottom: 13.0),
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            hintStyle: const TextStyle(
                              color: AppColors.todoTitle,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 40.0,
                    height: 32.0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 1.0,
                          color: AppColors.greyFEF,
                        ),
                        Obx(
                          () => Container(
                            alignment: Alignment.center,
                            child: controller.showCustomerTagsLoader.value
                                ? const SizedBox(
                                    height: 20.0,
                                    width: 20.0,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.0,
                                        color: AppColors.black0E0,
                                      ),
                                    ),
                                  )
                                : const Icon(Icons.arrow_drop_down_outlined),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _listRow(Country country) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          controller.changeSelectedCountry(country);
          Get.back();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: [
                  const SizedBox(width: 20),
                  _flagWidget(country),
                  const SizedBox(width: 15),
                ],
              ),
              Expanded(
                child: Text(
                  country.displayName.tr,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _listRowMainContact(Country country) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          controller.changeMainContactSelectedCountry(country);
          Get.back();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: [
                  const SizedBox(width: 20),
                  _flagWidget(country),
                  const SizedBox(width: 15),
                ],
              ),
              Expanded(
                child: Text(
                  country.displayName.tr,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _flagWidget(Country country) {
    return SizedBox(
      child: _emojiText(country),
    );
  }

  Widget _emojiText(Country country) => Text(
        Util.countryCodeToEmoji(country.countryCode),
      );

  Widget _clearButton(TextEditingController companyTextController) {
    return InkWell(
      onTap: () {
        companyTextController.clear();
        controller.updateValue(false);
      },
      child: const Icon(
        Icons.close_rounded,
        size: 17.0,
        color: AppColors.todoTitle,
      ),
    );
  }
}
