import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/domain/entity/part_entity.dart';
import 'package:direct_sale/domain/entity/part_library_entity.dart';
import 'package:direct_sale/domain/entity/tax_rate_entity.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/controllers/add_direct_sale_controller.dart';
import 'package:direct_sale/presentation/widgets/common/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/services/app_get_view_stateful.dart';
import '../../../widgets/textfield/generic_numeric_textfield.dart';
import '../../../widgets/textfield/search_select_textfield.dart';
import '../model/drop_down_item.dart';
import '../widget/overlay_manager.dart';

class AddPartForm extends GetStatefulWidget<AddDirectSaleController> {
  final bool switchedState;

  const AddPartForm({
    required this.switchedState,
    super.key,
  });

  @override
  State<StatefulWidget> createState() {
    return _AddPartFormState();
  }
}

class _AddPartFormState extends State<AddPartForm> {
  final GlobalKey _selectPartKey = GlobalKey();
  final GlobalKey _selectPartLibraryKey = GlobalKey();
  final GlobalKey _selectTaxRateKey = GlobalKey();

  GlobalKey? _currentButtonKey;

  void _showOverlay(
      GlobalKey buttonKey, List<DropDownItem> items, bool? stateError) {
    if (_currentButtonKey == buttonKey) {
      // If the same button is tapped, remove the overlay
      OverlayManager().overlayDropDownWidget.removeOverlay();
      _currentButtonKey = null; // Reset the current button key
    } else {
      // Show the overlay for the selected button
      OverlayManager().overlayDropDownWidget.showOverlay(
            context: context,
            buttonKey: buttonKey,
            items: items,
            isShowingError: stateError,
            onItemSelect: (selectedItem) {
              if (selectedItem.model is PartLibraryEntity) {
                PartLibraryEntity partLibraryEntity =
                    selectedItem.model as PartLibraryEntity;
                widget.controller
                    .setPartLibraryText(partLibraryEntity.description);
                widget.controller.currentLibraryPart = partLibraryEntity;
                widget.controller.partsLibraryId.value =
                    partLibraryEntity.id.toString();
                if (widget.controller.currentPart != null &&
                    partLibraryEntity.id !=
                        widget.controller.currentPart?.partLibraryId) {
                  widget.controller.currentPart = null;
                  widget.controller.setPartText('');
                  widget.controller.partsFromLibrary.clear();
                  widget.controller.isInvalidFields['addPart'] = true;
                  widget.controller.errorMessages['addPart'] =
                      'This field is required';
                }
                widget.controller.isInvalidFields['addPartLibrary'] = false;
                widget.controller.errorMessages['addPartLibrary'] = '';
              }
              if (selectedItem.model is PartEntity) {
                PartEntity partEntity = selectedItem.model as PartEntity;
                widget.controller.setPartText(partEntity.description);
                widget.controller.currentPart = partEntity;
                widget.controller.isInvalidFields['addPart'] = false;
                widget.controller.errorMessages['addPart'] = '';
                widget.controller.fillDataFromPartEntity(partEntity);
                int? partLibraryId = partEntity.partLibraryId;

                var foundItem = widget.controller.partsLibrary.firstWhereOrNull(
                  (item) =>
                      item.model is PartLibraryEntity &&
                      (item.model as PartLibraryEntity).id == partLibraryId,
                );

                PartLibraryEntity? foundPartLibrary =
                    foundItem?.model as PartLibraryEntity?;

                if (foundPartLibrary != null) {
                  widget.controller
                      .setPartLibraryText(foundPartLibrary.description);
                  widget.controller.isInvalidFields['addPartLibrary'] = false;
                  widget.controller.errorMessages['addPartLibrary'] = '';
                  widget.controller.currentLibraryPart = foundPartLibrary;
                  widget.controller.partsLibraryId.value =
                      foundPartLibrary.id.toString();
                } else {
                  widget.controller.setPartLibraryText('');
                  widget.controller.currentLibraryPart = null;
                  showSnackBar(description: 'Part Library does not exist');
                }
              }
              if (selectedItem.model is TaxRateEntity) {
                TaxRateEntity taxRateEntity =
                    selectedItem.model as TaxRateEntity;
                widget.controller.currentTaxRate = taxRateEntity;
                widget.controller.setTaxRateValue(taxRateEntity.value ?? 0.0);
                widget.controller.setTaxRateText(taxRateEntity.description);
              }
              OverlayManager()
                  .overlayDropDownWidget
                  .removeOverlay(); // Remove overlay after selection
              _currentButtonKey = null; // Reset the current button key
            },
          );
      _currentButtonKey = buttonKey; // Update the current button key
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: <Widget>[
          if (widget.controller.addUsePartFromLibrarySwitchStatus.value) ...[
            Row(
              children: <Widget>[
                Expanded(
                  child: SearchSelectTextField(
                    key: _selectPartKey,
                    titleText: LocaleKeys.addDirectSale_part.tr,
                    titleFontSize: 13.0,
                    optionTextFontSize: 13.0,
                    isRequired: true,
                    hintText: LocaleKeys.common_select_an_option.tr,
                    height: 32.0,
                    readOnly: false,
                    isInvalid:
                        widget.controller.isInvalidFields['addPart'] ?? false,
                    invalidText:
                        widget.controller.errorMessages['addPart'] ?? '',
                    contentPadding: const EdgeInsets.only(
                        left: 12, top: 6, right: 36, bottom: 6),
                    onClear: () {
                      setState(() {
                        widget.controller.isInvalidFields['addPart'] = true;
                        widget.controller.errorMessages['addPart'] =
                            'This field is required';
                        widget
                            .controller.addPartSelectOptionTextEditingController
                            .clear();
                        widget.controller.currentPart = null;
                      });
                    },
                    onPressed: () async {
                      if (widget.controller.currentLibraryPart != null &&
                          widget.controller.partsLibraryId.value != '') {
                        if (widget.controller.partsFromLibrary.isNotEmpty) {
                          // Show the overlay if parts are already loaded
                          _showOverlay(
                              _selectPartKey,
                              widget.controller.partsFromLibrary,
                              widget.controller.isInvalidFields['addPart']);
                        } else {
                          // Fetch parts if the list is empty
                          await widget.controller.fetchParts(
                              widget.controller.partsLibraryId.value,
                              widget.controller.isLoadingAddPart);

                          // Check again after fetching if the parts list is populated
                          if (widget.controller.partsFromLibrary.isNotEmpty) {
                            _showOverlay(
                                _selectPartKey,
                                widget.controller.partsFromLibrary,
                                widget.controller.isInvalidFields['addPart']);
                          } else {
                            showSnackBar(description: 'No Part Exist');
                          }
                        }
                      } else {
                        await widget.controller.fetchParts(
                            widget.controller.partsLibraryId.value,
                            widget.controller.isLoadingAddPart);

                        // Check again after fetching if the parts list is populated
                        if (widget.controller.partsFromLibrary.isNotEmpty) {
                          _showOverlay(
                              _selectPartKey,
                              widget.controller.partsFromLibrary,
                              widget.controller.isInvalidFields['addPart']);
                        } else {
                          showSnackBar(description: 'No Part Exist');
                        }
                      }
                    },
                    showCircularProgressIndicator:
                        widget.controller.isLoadingAddPart.value,
                    controller: widget
                        .controller.addPartSelectOptionTextEditingController,
                  ),
                ),
                gapW24,
                Expanded(
                  child: SearchSelectTextField(
                    key: _selectPartLibraryKey,
                    titleText: LocaleKeys.addDirectSale_library.tr,
                    titleFontSize: 13.0,
                    optionTextFontSize: 13.0,
                    isRequired: true,
                    hintText: LocaleKeys.common_select_an_option.tr,
                    height: 32.0,
                    readOnly: false,
                    isInvalid:
                        widget.controller.isInvalidFields['addPartLibrary'] ??
                            false,
                    invalidText:
                        widget.controller.errorMessages['addPartLibrary'] ?? '',
                    contentPadding: const EdgeInsets.only(
                        left: 12, top: 6, right: 36, bottom: 6),
                    onClear: () {
                      setState(() {
                        widget.controller.currentLibraryPart = null;
                        widget.controller
                            .addPartSelectLibraryOptionTextEditingController
                            .clear();
                        widget.controller.isInvalidFields['addPartLibrary'] =
                            true;
                        widget.controller.errorMessages['addPartLibrary'] =
                            'This field is required';
                        widget.controller.partsFromLibrary.value = List.empty();
                        widget.controller.partsLibraryId.value = '';

                        widget
                            .controller.addPartSelectOptionTextEditingController
                            .clear();
                        widget.controller.currentPart = null;
                        widget.controller.isInvalidFields['addPart'] = true;
                        widget.controller.errorMessages['addPart'] =
                            'This field is required';
                      });
                    },
                    onPressed: () async {
                      // Check if partsLibrary is already populated
                      if (widget.controller.partsLibrary.isNotEmpty) {
                        // Show the overlay if the part library is already loaded
                        _showOverlay(
                            _selectPartLibraryKey,
                            widget.controller.partsLibrary,
                            widget
                                .controller.isInvalidFields['addPartLibrary']);
                      } else {
                        // Fetch parts library if the list is empty
                        await widget.controller.fetchPartsLibrary(
                            widget.controller.isLoadingAddLibrary);

                        // Check again after fetching if the parts library list is populated
                        if (widget.controller.partsLibrary.isNotEmpty) {
                          _showOverlay(
                              _selectPartLibraryKey,
                              widget.controller.partsLibrary,
                              widget.controller
                                  .isInvalidFields['addPartLibrary']);
                        } else {
                          showSnackBar(description: 'No Part Library Exist');
                        }
                      }
                    },
                    showCircularProgressIndicator:
                        widget.controller.isLoadingAddLibrary.value,
                    controller: widget.controller
                        .addPartSelectLibraryOptionTextEditingController,
                  ),
                ),
              ],
            ),
            gapH4
          ],
          Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  children: <Widget>[
                    Expanded(
                        child: Obx(
                      () => GenericNumericTextField(
                          titleText: LocaleKeys.addDirectSale_part_quantity.tr,
                          titleFontSize: 13,
                          textAlign: TextAlign.start,
                          hintText: LocaleKeys.common_default_value.tr,
                          height: 32.0,
                          textFontSize: 13.0,
                          isSuffixIconRequired: true,
                          errorText: widget.controller
                                  .errorMessages['addPartQuantity'] ??
                              '',
                          controller: widget
                              .controller.addPartQuantityTextEditingController,
                          onChanged: (value) {
                            widget.controller.validateInput(
                              'addPartQuantity',
                              'add',
                              value,
                              minValue: 0,
                              emptyMessage: 'Please enter a value.',
                              invalidMessage: 'Value cannot be less than',
                            );
                          }),
                    )),
                    gapW24,
                    Expanded(
                      child: Obx(
                        () => GenericNumericTextField(
                          titleText: LocaleKeys.addDirectSale_cost_per_unit.tr,
                          titleFontSize: 13.0,
                          textAlign: TextAlign.start,
                          hintText: LocaleKeys.common_default_value.tr,
                          height: 32.0,
                          textFontSize: 13.0,
                          isSuffixIconRequired: false,
                          showPrefixSymbol: true,
                          errorText: widget
                                  .controller.errorMessages['addCostPerUnit'] ??
                              '',
                          controller: widget.controller
                              .addPartCostPerUnitTextEditingController,
                          onChanged: (value) {
                            widget.controller.validateInput(
                              'addCostPerUnit',
                              'add',
                              value,
                              minValue: 0,
                              emptyMessage: 'Please enter a value.',
                              invalidMessage: 'Value cannot be less than',
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              gapW24,
              Expanded(
                child: Obx(
                  () => GenericNumericTextField(
                      titleText: LocaleKeys.addDirectSale_sell_per_unit.tr,
                      titleFontSize: 13.0,
                      textAlign: TextAlign.start,
                      hintText: LocaleKeys.common_default_value.tr,
                      height: 32.0,
                      textFontSize: 13.0,
                      isSuffixIconRequired: false,
                      showPrefixSymbol: true,
                      errorText:
                          widget.controller.errorMessages['addSellPerUnit'] ??
                              '',
                      controller: widget
                          .controller.addPartSellPerUnitTextEditingController,
                      onChanged: (value) {
                        widget.controller.validateInput(
                          'addSellPerUnit',
                          'add',
                          value,
                          minValue: 0,
                          emptyMessage: 'Please enter a value.',
                          invalidMessage: 'Value cannot be less than',
                        );
                      }),
                ),
              ),
            ],
          ),
          gapH4,
          Row(
            children: <Widget>[
              Expanded(
                child: GenericNumericTextField(
                  titleText: LocaleKeys.addDirectSale_discounted_by.tr,
                  titleFontSize: 13.0,
                  textAlign: TextAlign.start,
                  hintText: LocaleKeys.common_default_value.tr,
                  height: 32.0,
                  textFontSize: 13.0,
                  isSuffixIconRequired: false,
                  showPrefixSymbol: true,
                  controller: widget
                      .controller.addPartDiscountedByTextEditingController,
                  errorText:
                      widget.controller.errorMessages['addDiscount'] ?? '',
                  onChanged: (value) {
                    double totalSell = widget.controller.addPartQuantity *
                        widget.controller.addPartSellPerUnit;
                    widget.controller.validateInput(
                      'addDiscount',
                      'add',
                      value,
                      minValue: 0,
                      emptyMessage: 'Please enter a discount value.',
                      invalidMessage: 'Value cannot be less than',
                      discountInvalidMessage:
                          'Discount cannot more than sell value',
                      totalPrice: totalSell,
                    );
                  },
                ),
              ),
              gapW24,
              Expanded(
                child: SearchSelectTextField(
                  key: _selectTaxRateKey,
                  titleText: LocaleKeys.addDirectSale_tax_rate.tr,
                  titleFontSize: 13.0,
                  optionTextFontSize: 13.0,
                  isRequired: false,
                  hintText: LocaleKeys.addDirectSale_no_tax.tr,
                  height: 32.0,
                  readOnly: false,
                  contentPadding: const EdgeInsets.only(
                      left: 12, top: 6, right: 36, bottom: 6),
                  onPressed: () async {
                    // Check if taxRates is already populated
                    if (widget.controller.taxRates.isNotEmpty) {
                      // Show the overlay if the tax rates are already loaded
                      _showOverlay(
                          _selectTaxRateKey,
                          widget.controller.taxRates,
                          widget.controller.isInvalidFields['taxRate']);
                    } else {
                      // Fetch tax rates if the list is empty
                      await widget.controller
                          .fetchTaxRates(widget.controller.isLoadingAddTaxRate);

                      // Check again after fetching if the tax rates list is populated
                      if (widget.controller.taxRates.isNotEmpty) {
                        _showOverlay(
                            _selectTaxRateKey,
                            widget.controller.taxRates,
                            widget.controller.isInvalidFields['taxRate']);
                      } else {
                        showSnackBar(description: 'No Tax Rate Exist');
                      }
                    }
                  },
                  showCircularProgressIndicator:
                      widget.controller.isLoadingAddTaxRate.value,
                  controller: widget.controller
                      .addPartSelectTaxRateOptionTextEditingController,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
