import 'dart:async';

import 'package:direct_sale/app/config/app_constant.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/domain/entity/site_entity.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/controllers/add_direct_sale_controller.dart';
import 'package:direct_sale/presentation/widgets/app_radio.dart';
import 'package:direct_sale/presentation/widgets/common/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/config/app_colors.dart';
import '../../../../app/services/app_get_view_stateful.dart';
import '../../../../domain/entity/customer_entity.dart';
import '../../../../domain/entity/search_place_entity.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/textfield/exapandable_text_field.dart';
import '../../../widgets/textfield/form_textfield.dart';
import '../../../widgets/textfield/search_select_textfield.dart';
import '../model/drop_down_item.dart';
import '../widget/overlay_manager.dart';

class CustomerForm extends GetStatefulWidget<AddDirectSaleController> {
  const CustomerForm({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CustomerFormState();
  }
}

class _CustomerFormState extends State<CustomerForm> {
  final GlobalKey _selectCustomerKey = GlobalKey();
  final GlobalKey _selectSiteKey = GlobalKey();
  final GlobalKey _addressKey = GlobalKey();
  Timer? _debounce;
  GlobalKey? _currentButtonKey;

  _onSearchChanged(String value) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      OverlayManager().overlayDropDownWidget.removeOverlay();
      _currentButtonKey = null; // Reset the current button key
      await widget.controller.makeSuggestion(value);
      _showOverlay(_addressKey, widget.controller.addressDropDownItems, null);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel(); // Cancel the timer if it exists
    super.dispose();
  }

  void _showOverlay(GlobalKey buttonKey, List<DropDownItem> items, bool? stateError,
      {bool hideDropdown = true}) {
    if (_currentButtonKey == buttonKey && hideDropdown == true) {
      // If the same button is tapped, remove the overlay
      OverlayManager().overlayDropDownWidget.removeOverlay();
      _currentButtonKey = null; // Reset the current button key
    } else if (hideDropdown == false) {
      // If the same button is tapped, remove the overlay
      OverlayManager().overlayDropDownWidget.removeOverlay();
      _currentButtonKey = null; // Reset the current button key
      OverlayManager().overlayDropDownWidget.showOverlay(
            context: context,
            isShowingError: stateError,
            buttonKey: buttonKey,
            items: items,
            onItemSelect: (selectedItem) async {
              if (selectedItem.model is CustomerEntity) {
                CustomerEntity customerEntity =
                    selectedItem.model as CustomerEntity;
                widget.controller.setCustomerText(customerEntity);
                widget.controller.selectedCustomer.value = customerEntity;
                widget.controller.isInvalidFields['customer'] = false;
                widget.controller.errorMessages['customer'] = '';
                if (customerEntity.customerId != null) {
                  widget.controller.customerId.value =
                      customerEntity.customerId!;
                  if (!(customerEntity.customerId ==
                      widget.controller.selectedSite.value?.customerId)) {
                    widget.controller.selectedSite.value = null;
                    widget.controller.setSiteText('');
                    widget.controller.isInvalidFields['site'] = true;
                    widget.controller.errorMessages['site'] =
                        'This field is required';
                    widget.controller.siteDropDownItems.clear();
                  }
                }
              }
              if (selectedItem.model is SiteEntity) {
                SiteEntity siteEntity = selectedItem.model as SiteEntity;
                widget.controller.selectedSite.value = siteEntity;
                widget.controller.setSiteText(siteEntity.customer!);
                widget.controller.isInvalidFields['site'] = false;
                widget.controller.errorMessages['site'] = '';
                String customerId = siteEntity.customerId.toString();

                var foundItem =
                    widget.controller.customerDropDownItems.firstWhereOrNull(
                  (item) =>
                      item.model is CustomerEntity &&
                      (item.model as CustomerEntity).customerId == customerId,
                );

                CustomerEntity? foundCustomer =
                    foundItem?.model as CustomerEntity?;

                if (foundCustomer != null) {
                  widget.controller.setCustomerText(foundCustomer);
                  widget.controller.selectedCustomer.value = foundCustomer;
                  widget.controller.isInvalidFields['customer'] = false;
                  widget.controller.errorMessages['customer'] = '';
                  widget.controller.siteDropDownItems.clear();
                  widget.controller.customerId.value =
                      foundCustomer.customerId.toString();
                } else {
                  final dropdownData = await widget.controller
                      .fetchCustomers(customerId, isReloadLoadCustomer: true);
                  var foundItem = dropdownData.firstWhereOrNull(
                    (item) =>
                        item.model is CustomerEntity &&
                        (item.model as CustomerEntity).customerId == customerId,
                  );

                  CustomerEntity? foundCustomer =
                      foundItem?.model as CustomerEntity?;

                  if (foundCustomer != null) {
                    widget.controller.setCustomerText(foundCustomer);
                    widget.controller.selectedCustomer.value = foundCustomer;
                    widget.controller.isInvalidFields['customer'] = false;
                    widget.controller.errorMessages['customer'] = '';
                    widget.controller.customerId.value =
                        foundCustomer.customerId.toString();
                  } else {
                    showSnackBar(
                        description: 'Customer Not Exist Against this site');
                  }
                }
              }
              if (selectedItem.model is PredictionEntity) {
                PredictionEntity predictionEntity =
                    selectedItem.model as PredictionEntity;
                widget.controller.deliveryLocationTextEditingController.text =
                    predictionEntity.description ?? '';
              }
              OverlayManager().overlayDropDownWidget.removeOverlay();
              _currentButtonKey = null;
            },
          );
      _currentButtonKey = buttonKey; // Update the current button key
    } else {
      // Show the overlay for the selected button
      OverlayManager().overlayDropDownWidget.showOverlay(
            context: context,
            isShowingError: stateError,
            buttonKey: buttonKey,
            items: items,
            onItemSelect: (selectedItem) async {
              if (selectedItem.model is CustomerEntity) {
                CustomerEntity customerEntity =
                    selectedItem.model as CustomerEntity;
                widget.controller.setCustomerText(customerEntity);
                widget.controller.selectedCustomer.value = customerEntity;
                widget.controller.isInvalidFields['customer'] = false;
                widget.controller.errorMessages['customer'] = '';
                if (customerEntity.customerId != null) {
                  widget.controller.customerId.value =
                      customerEntity.customerId!;
                  if (!(customerEntity.customerId ==
                      widget.controller.selectedSite.value?.customerId)) {
                    widget.controller.selectedSite.value = null;
                    widget.controller.setSiteText('');
                    widget.controller.isInvalidFields['site'] = true;
                    widget.controller.errorMessages['site'] =
                        LocaleKeys.errorMessage_field_is_required.tr;
                    widget.controller.siteDropDownItems.clear();
                  }
                }
              }
              if (selectedItem.model is SiteEntity) {
                SiteEntity siteEntity = selectedItem.model as SiteEntity;
                widget.controller.selectedSite.value = siteEntity;
                widget.controller.setSiteText(siteEntity.customer!);
                widget.controller.isInvalidFields['site'] = false;
                widget.controller.errorMessages['site'] = '';
                String customerId = siteEntity.customerId.toString();

                var foundItem =
                    widget.controller.customerDropDownItems.firstWhereOrNull(
                  (item) =>
                      item.model is CustomerEntity &&
                      (item.model as CustomerEntity).customerId == customerId,
                );

                CustomerEntity? foundCustomer =
                    foundItem?.model as CustomerEntity?;

                if (foundCustomer != null) {
                  widget.controller.setCustomerText(foundCustomer);
                  widget.controller.selectedCustomer.value = foundCustomer;
                  widget.controller.isInvalidFields['customer'] = false;
                  widget.controller.errorMessages['customer'] = '';
                  widget.controller.siteDropDownItems.clear();
                  widget.controller.customerId.value =
                      foundCustomer.customerId.toString();
                } else {
                  final dropdownData = await widget.controller
                      .fetchCustomers(customerId, isReloadLoadCustomer: true);
                  var foundItem = dropdownData.firstWhereOrNull(
                    (item) =>
                        item.model is CustomerEntity &&
                        (item.model as CustomerEntity).customerId == customerId,
                  );

                  CustomerEntity? foundCustomer = foundItem?.model as CustomerEntity?;

                  if (foundCustomer != null) {
                    widget.controller.setCustomerText(foundCustomer);
                    widget.controller.selectedCustomer.value = foundCustomer;
                    widget.controller.isInvalidFields['customer'] = false;
                    widget.controller.errorMessages['customer'] = '';
                    widget.controller.customerId.value = foundCustomer.customerId.toString();
                  } else {
                    showSnackBar(description: 'Customer Not Exist Against this site');
                  }
                }
              }
              if (selectedItem.model is PredictionEntity) {
                PredictionEntity predictionEntity = selectedItem.model as PredictionEntity;
                widget.controller.deliveryLocationTextEditingController.text =
                    predictionEntity.description ?? '';
              }
              OverlayManager().overlayDropDownWidget.removeOverlay();
              _currentButtonKey = null;
            },
          );
      _currentButtonKey = buttonKey; // Update the current button key
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: <Widget>[
              const Icon(
                Icons.person,
                size: 24.0,
                color: AppColors.black333,
              ),
              gapW8,
              AppText.body(
                LocaleKeys.addDirectSale_customer.tr,
                fontSize: 20.0,
                fontWeight: FontWeightType.bold,
              ),
            ],
          ),
          gapH12,
          AppRadioGroup(
            options: [
              LocaleKeys.addDirectSale_existing_customer.tr,
              LocaleKeys.addDirectSale_walk_in_customer.tr
            ],
            selectedOption: widget.controller.selectedOption,
            onOptionSelected: (String option) {
              setState(() {
                widget.controller.selectedOption = option;
                widget.controller.onRadioCustomerSelected(option);
              });
            },
          ),
          gapH12,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SearchSelectTextField(
                      key: _selectCustomerKey,
                      titleText: LocaleKeys.addDirectSale_customer.tr,
                      titleFontSize: 13.0,
                      optionTextFontSize: 13.0,
                      isRequired: true,
                      hintText: LocaleKeys.common_select_an_option.tr,
                      height: 32.0,
                      isInvalid:
                          widget.controller.isInvalidFields['customer'] ??
                              false,
                      invalidText:
                          widget.controller.errorMessages['customer'] ?? '',
                      contentPadding: const EdgeInsets.only(
                          left: 12, top: 6, right: 36, bottom: 6),
                      onClear: () => _clearCustomer(),
                      showSuffixIcon:
                          !widget.controller.isTextFieldEnabled.value,
                      readOnly: widget.controller.isTextFieldEnabled.value,
                      backgroundColor: widget.controller.backgroundColor,
                      showAddedWidget: true,
                      onAddPressed: () {
                        widget.controller.addCustomer();
                      },
                      onChanged: (value) => _onTextChangeCustomer(value),
                      onPressed: () => _onPressCustomer(),
                      showCircularProgressIndicator:
                          widget.controller.isLoadingCustomer.value,
                      controller:
                          widget.controller.customerOptionTextEditingController,
                    )
                  ],
                ),
              ),
              gapW24,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SearchSelectTextField(
                      key: _selectSiteKey,
                      titleText: LocaleKeys.addDirectSale_site.tr,
                      titleFontSize: 13.0,
                      optionTextFontSize: 13.0,
                      isRequired: true,
                      hintText: LocaleKeys.common_select_an_option.tr,
                      height: 32.0,
                      readOnly: widget.controller.isTextFieldEnabled.value,
                      isInvalid:
                          widget.controller.isInvalidFields['site'] ?? false,
                      invalidText:
                          widget.controller.errorMessages['site'] ?? '',
                      backgroundColor: widget.controller.backgroundColor,
                      contentPadding: const EdgeInsets.only(
                          left: 12, top: 6, right: 36, bottom: 6),
                      onClear: () => _clearSite(),
                      showAddedWidget: true,
                      onAddPressed: () {
                        widget.controller.addSite(context);
                      },
                      showSuffixIcon:
                          !widget.controller.isTextFieldEnabled.value,
                      onPressed: () => _onPressSite(),
                      showCircularProgressIndicator:
                          widget.controller.isLoadingSite.value,
                      controller:
                          widget.controller.siteOptionTextEditingController,
                      onChanged: (value) => _onTextChangeSite(value),
                    )
                  ],
                ),
              ),
            ],
          ),
          gapH4,
          Row(
            children: [
              Expanded(
                child: FormTextField(
                  titleText: LocaleKeys.addDirectSale_invoice_to.tr,
                  hintText: LocaleKeys.common_enter_your_value.tr,
                  maxLength: TextConstants.maximumTextLength,
                  controller: widget.controller.invoiceToTextEditingController,
                ),
              ),
              gapW24,
              Expanded(
                child: FormTextField(
                    titleText: LocaleKeys.addDirectSale_account_number.tr,
                    hintText: LocaleKeys.common_enter_your_value.tr,
                    maxLength: TextConstants.maximumTextLength,
                    controller:
                        widget.controller.accountNumberTextEditingController),
              ),

            ],
          ),
          FormTextField(
            key: _addressKey,
            titleText: LocaleKeys.addDirectSale_delivery_location.tr,
            hintText: LocaleKeys.common_enter_your_value.tr,
            maxLength: TextConstants.maximumTextLength,
            controller: widget.controller.deliveryLocationTextEditingController,
            onChanged: _onSearchChanged,
          ),
          ExpandableTextField(
            titleText: LocaleKeys.addDirectSale_description.tr,
            isRequired: true,
            limitCharacters: TextConstants.maximumDescriptionLength,
            isInvalid: widget.controller.isInvalidFields['PartName'] ?? false,
            controller: widget.controller.descriptionTextEditingController,
          ),
        ],
      ),
    );
  }

  void _clearCustomer() {
    // clear customer value
    widget.controller.customerOptionTextEditingController.clear();
    widget.controller.selectedCustomer.value = null;
    widget.controller.siteDropDownItems.clear();
    widget.controller.customerDropDownItems.clear();
    widget.controller.customerId.value = '';
    widget.controller.searchCustomer.value = '';
    widget.controller.isInvalidFields['customer'] = true;
    widget.controller.errorMessages['customer'] =
        LocaleKeys.errorMessage_field_is_required.tr;

    // clear site value
    if (widget.controller.siteOptionTextEditingController.text.isNotEmpty) {
      widget.controller.siteOptionTextEditingController.clear();
      widget.controller.selectedSite.value = null;
      widget.controller.searchSite.value = '';
      widget.controller.isInvalidFields['site'] = true;
      widget.controller.errorMessages['site'] =
          LocaleKeys.errorMessage_field_is_required.tr;
    }
  }

  void _clearSite() {
    widget.controller.siteOptionTextEditingController.clear();
    widget.controller.selectedSite.value = null;
    widget.controller.siteDropDownItems.clear();
    widget.controller.searchSite.value = '';
    widget.controller.isInvalidFields['site'] = true;
    widget.controller.errorMessages['site'] =
        LocaleKeys.errorMessage_field_is_required.tr;
  }

  void _onTextChangeCustomer(String value) async {
    widget.controller.isInvalidFields['customer'] = false;
    widget.controller.errorMessages['customer'] = '';
    widget.controller.customerDropDownItems.clear();
    widget.controller.searchCustomer.value = value;
    await widget.controller
        .fetchCustomers(widget.controller.searchCustomer.value);
    _showOverlay(_selectCustomerKey, widget.controller.customerDropDownItems,
        widget.controller.isInvalidFields['customer'],
        hideDropdown: false);
  }

  void _onTextChangeSite(String value) async {
    if (widget.controller.searchSite.value != value) {
      widget.controller.isInvalidFields['site'] = false;
      widget.controller.errorMessages['site'] = '';
      widget.controller.siteDropDownItems.clear();
      widget.controller.searchSite.value = value;
      await widget.controller.fetchSites(
        searchFilter: widget.controller.searchSite.value,
      );
    }
    _showOverlay(_selectSiteKey, widget.controller.siteDropDownItems,
        widget.controller.isInvalidFields['site'],
        hideDropdown: false);
  }

  void _onPressCustomer() async {
    if (!widget.controller.isTextFieldEnabled.value) {
      if (widget.controller.customerDropDownItems.isNotEmpty) {
        _showOverlay(
            _selectCustomerKey,
            widget.controller.customerDropDownItems,
            widget.controller.isInvalidFields['customer']);
      } else {
        await widget.controller
            .fetchCustomers(widget.controller.searchCustomer.value);
        _showOverlay(
            _selectCustomerKey,
            widget.controller.customerDropDownItems,
            widget.controller.isInvalidFields['customer']);
      }
    }
  }

  void _onPressSite() async {
    if (!widget.controller.isTextFieldEnabled.value) {
      if (widget.controller.selectedCustomer.value == null) {
        if (widget.controller.siteDropDownItems.isNotEmpty) {
          // If siteDropDownItems is already populated, show the overlay
          _showOverlay(_selectSiteKey, widget.controller.siteDropDownItems,
              widget.controller.isInvalidFields['site']);
        } else {
          // Fetch the sites if the list is empty
          await widget.controller.fetchSites(
            searchFilter: widget.controller.searchSite.value,
          );
          _showOverlay(_selectSiteKey, widget.controller.siteDropDownItems,
              widget.controller.isInvalidFields['site']);
        }
      } else {
        if (widget.controller.siteDropDownItems.isNotEmpty) {
          // If siteDropDownItems is already populated, show the overlay
          _showOverlay(_selectSiteKey, widget.controller.siteDropDownItems,
              widget.controller.isInvalidFields['site']);
        } else {
          // Fetch the sites if the list is empty
          await widget.controller.fetchSites(
            searchFilter: widget.controller.searchSite.value,
          );
          _showOverlay(_selectSiteKey, widget.controller.siteDropDownItems,
              widget.controller.isInvalidFields['site']);
        }
      }
    }
  }
}
