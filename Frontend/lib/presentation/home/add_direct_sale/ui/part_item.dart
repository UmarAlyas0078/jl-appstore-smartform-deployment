import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/model/part.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/services/app_get_view_stateful.dart';
import '../../../../domain/entity/part_entity.dart';
import '../../../../domain/entity/part_library_entity.dart';
import '../../../../domain/entity/tax_rate_entity.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/button/primary_button.dart';
import '../../../widgets/common/snack_bar.dart';
import '../../../widgets/textfield/generic_numeric_textfield.dart';
import '../../../widgets/textfield/primary_textfield.dart';
import '../../../widgets/textfield/search_select_textfield.dart';
import '../controllers/add_direct_sale_controller.dart';
import '../model/drop_down_item.dart';
import '../widget/custom_app_switch.dart';
import '../widget/overlay_manager.dart';
import 'add_part_header.dart';

class PartItem extends GetStatefulWidget<AddDirectSaleController> {
  const PartItem({
    super.key,
    required this.part,
    required this.onDelete,
    required this.currentIndex,
    required this.isExpanded,
    required this.onToggle,
  });

  final Part part;
  final VoidCallback onDelete;
  final int currentIndex;
  final bool isExpanded;
  final VoidCallback onToggle;

  @override
  State<PartItem> createState() => _PartItemState();
}

class _PartItemState extends State<PartItem> {
  bool _isHovered = false;

  final GlobalKey _selectEditPartKey = GlobalKey();
  final GlobalKey _selectEditPartLibraryKey = GlobalKey();
  final GlobalKey _selectEditTaxRateKey = GlobalKey();

  GlobalKey? _currentButtonKey;

  RxBool switchState = false.obs;

  final GlobalKey _deleteButtonKey = GlobalKey();
  OverlayEntry? _overlayEntry;

  late TextEditingController _quantityController;
  late TextEditingController _costController;
  late TextEditingController _sellController;
  late TextEditingController _discountedByController;

  late TextEditingController _selectPartController;
  late TextEditingController _selectLibraryController;
  late TextEditingController _selectTaxRateController;
  late TextEditingController _partNameTextEditingController;

  @override
  void initState() {
    switchState.value = widget.part.usePartFromLibrary;
    _quantityController = TextEditingController(
        text: widget.part.partQuantity.toStringAsFixed(2));
    _costController =
        TextEditingController(text: widget.part.costPerUnit.toStringAsFixed(2));
    _sellController =
        TextEditingController(text: widget.part.sellPerUnit.toStringAsFixed(2));
    _discountedByController = TextEditingController(
        text: widget.part.discountedBy.toStringAsFixed(2));

    _selectPartController = TextEditingController();
    _selectLibraryController = TextEditingController();
    _selectTaxRateController = TextEditingController();
    _partNameTextEditingController =
        TextEditingController(text: widget.part.partName);

    if (widget.part.partEntity != null) {
      _selectPartController.text = widget.part.partEntity!.description;
    }
    if (widget.part.partLibraryEntity != null) {
      _selectLibraryController.text =
          widget.part.partLibraryEntity!.description;
    }
    if (widget.part.taxRateEntity != null) {
      _selectTaxRateController.text = widget.part.taxRateEntity!.description;
    } else {
      _selectTaxRateController.text =
          widget.controller.addTaxRateEditingControllerText;
    }

    _partNameTextEditingController.addListener(_onUpdateName);
    _quantityController.addListener(_onQuantityChange);
    _costController.addListener(_onCostChange);
    _sellController.addListener(_onSellChange);
    _discountedByController.addListener(_onDiscountChange);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onToggle,
      child: SizedBox(
        child: MouseRegion(
          onEnter: (event) => setState(() => _isHovered = true),
          onExit: (event) => setState(() => _isHovered = false),
          child: AnimatedContainer(
            duration: const Duration(
                milliseconds: 300), // Animation duration for expansion
            padding: const EdgeInsets.fromLTRB(24.0, 12.0, 24.0, 16.0),
            decoration: BoxDecoration(
              color: _isHovered && !widget.isExpanded
                  ? AppColors.grey90
                  : AppColors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.greyCCC, // Border color
                width: 1.0, // Border width
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                buildEditPartHeader(context),
                gapH4,
                if (!widget.isExpanded) ...[
                  SizedBox(
                    height: 20.0,
                    child: Row(
                      children: <Widget>[
                        AppText.primary(
                            '${LocaleKeys.txtQuantity_txt_quantity.tr}: ${widget.part.partQuantity.toStringAsFixed(2)}',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary('•',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary(
                            '${LocaleKeys.addDirectSale_cost_per_unit.tr}:£${widget.part.costPerUnit.toStringAsFixed(2)}',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary('•',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary(
                            '${LocaleKeys.addDirectSale_sell_per_unit.tr}:£${widget.part.sellPerUnit.toStringAsFixed(2)}',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary('•',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary(
                            '${LocaleKeys.txtDiscount_txt_discount.tr}:£${widget.part.discountedBy.toStringAsFixed(2)}',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary('•',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                        gapW8,
                        AppText.primary(
                            '${LocaleKeys.addDirectSale_tax.tr}:${widget.part.taxRateEntity?.value != null ? '${widget.part.taxRateEntity!.value?.toStringAsFixed(2)}%' : '0.00%'}',
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.grey77),
                      ],
                    ),
                  ),
                ],
                if (widget.isExpanded) ...[buildEditPartForm(context)],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildEditPartHeader(BuildContext context) {
    return SizedBox(
      // height: 32,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          _buildPartName(),
          _buildActionsRow(context),
        ],
      ),
    );
  }

  Widget _buildPartName() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.isExpanded) ...[
          Visibility(
            visible: widget.controller.showPartName.value,
            child: AppText.primary(
              _partNameTextEditingController.text,
              fontSize: 16,
              fontWeight: FontWeightType.semiBold,
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Visibility(
                visible: widget.controller.showPartNameField.value,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  child: PrimaryTextField(
                    height: 40.0,
                    textFontSize: 16.0,
                    controller: _partNameTextEditingController,
                    fontWeightType: FontWeightType.semiBold,
                    onChanged: (p0) {},
                    onFieldSubmitted: (p0) {
                      isShowPartName(false, true);
                    },
                    textColor: AppColors.black333,
                    contentPadding:
                        const EdgeInsets.all(18.0).copyWith(top: 11.0),
                    textInputType: TextInputType.text,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  isShowPartName(true, false);
                },
                child: Visibility(
                  visible: widget.controller.showPartName.value,
                  child: const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Icon(
                      Icons.edit,
                      color: AppColors.grey777,
                      size: 18.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ] else ...[
          AppText.primary(
            _partNameTextEditingController.text,
            fontSize: 16,
            fontWeight: FontWeightType.semiBold,
          ),
          const Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Icon(
              Icons.edit,
              color: AppColors.grey777,
              size: 18.0,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildActionsRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        if (widget.isExpanded) ...[
          Row(
            children: <Widget>[
              _buildSwitch(),
              gapW8,
              _buildSwitchLabel(),
            ],
          )
        ],
        gapW32,
        _buildDeleteButton(context),
      ],
    );
  }

  Widget _buildSwitch() {
    return CustomAppSwitch(
      outerWidth: 40.0,
      outerHeight: 20.0,
      innerWidth: 16.0,
      innerHeight: 16.0,
      leftOffset: 22.0,
      offset: 2,
      switchRadius: 16,
      activeColor: AppColors.green9A5,
      inactiveColor: AppColors.grey70,
      value: widget.part.usePartFromLibrary,
      onChanged: (v) {
        // setState(() {
        //   switchState.value = v;
        // });
        // _onEditPartSwitchChange(switchState.value);
      },
    );
  }

  Widget _buildSwitchLabel() {
    return SizedBox(
      height: 20.0,
      child: AppText.primary(
        LocaleKeys.addDirectSale_use_part_from_library.tr,
        fontSize: 14,
        fontWeight: FontWeightType.semiBold,
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return GestureDetector(
      key: _deleteButtonKey,
      onTap: () {
        showDeleteOverlay(context, _deleteButtonKey, widget.onDelete);
      },
      child: const SizedBox(
        height: 20.0,
        child: Icon(
          Icons.delete,
          size: 16.0,
          color: AppColors.red513,
        ),
      ),
    );
  }

  Widget buildEditPartForm(BuildContext context) {
    return Obx(
      () => Column(
        children: <Widget>[
          if (widget.part.usePartFromLibrary) ...[
            _buildEditPartSelectionRow(),
            gapH12,
          ],
          _buildPartDetailsRow(),
          gapH12,
          _buildDiscountAndTaxRow(),
        ],
      ),
    );
  }

  Widget _buildEditPartSelectionRow() {
    return Row(
      children: <Widget>[
        Expanded(
          child: _buildSearchSelectTextField(
            key: _selectEditPartKey,
            titleText: LocaleKeys.addDirectSale_part.tr,
            controller: _selectPartController,
            isLoading: widget.controller.isLoadingEditPart.value,
            onPressed: () async {
              if (widget.controller.editPartsLibraryId.value.isNotEmpty) {
                // Check if partsFromLibrary is already populated
                if (widget.controller.partsFromLibrary.isNotEmpty) {
                  // Show the overlay if parts are already loaded
                  _showOverlay(
                      _selectEditPartKey, widget.controller.partsFromLibrary);
                } else {
                  // Fetch parts if the list is empty
                  await widget.controller.fetchParts(
                      widget.controller.editPartsLibraryId.value,
                      widget.controller.isLoadingEditPart);

                  // Check again after fetching if the parts list is populated
                  if (widget.controller.partsFromLibrary.isNotEmpty) {
                    _showOverlay(
                        _selectEditPartKey, widget.controller.partsFromLibrary);
                  } else {
                    showSnackBar(description: 'No Part Exist');
                  }
                }
              } else {
                // Show a snackbar if no parts library is selected
                showSnackBar(description: "Select Part Library First");
              }
            },
            isInvalid: widget.controller.isInvalidFields['editPart'] ?? false,
            error: widget.controller.errorMessages['editPart'] ?? '',
          ),
        ),
        gapW24,
        Expanded(
          child: _buildSearchSelectTextField(
            key: _selectEditPartLibraryKey,
            titleText: LocaleKeys.addDirectSale_library.tr,
            controller: _selectLibraryController,
            isLoading: widget.controller.isLoadingEditLibrary.value,
            onPressed: () async {
              // Check if partsLibrary is already populated
              if (widget.controller.partsLibrary.isNotEmpty) {
                // Show the overlay if the part library is already loaded
                _showOverlay(
                    _selectEditPartLibraryKey, widget.controller.partsLibrary);
              } else {
                // Fetch parts library if the list is empty
                await widget.controller
                    .fetchPartsLibrary(widget.controller.isLoadingEditLibrary);

                // Check again after fetching if the parts library list is populated
                if (widget.controller.partsLibrary.isNotEmpty) {
                  _showOverlay(_selectEditPartLibraryKey,
                      widget.controller.partsLibrary);
                } else {
                  showSnackBar(description: 'No Part Library Exist');
                }
              }
            },
            isInvalid:
                widget.controller.isInvalidFields['editPartLibrary'] ?? false,
            error: widget.controller.errorMessages['editPartLibrary'] ?? '',
          ),
        ),
      ],
    );
  }

  Widget _buildSearchSelectTextField({
    required Key key,
    required String titleText,
    required TextEditingController controller,
    required VoidCallback onPressed,
    bool required = true,
    bool isInvalid = false,
    bool isLoading = false,
    String error = '',
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SearchSelectTextField(
          key: key,
          titleText: titleText,
          titleFontSize: 13.0,
          optionTextFontSize: 13.0,
          isRequired: required,
          readOnly: true,
          isInvalid: isInvalid,
          invalidText: error,
          hintText: LocaleKeys.common_select_an_option.tr,
          height: 32.0,
          contentPadding:
              const EdgeInsets.only(left: 12, top: 6, right: 36, bottom: 6),
          onPressed: () {},
          showCircularProgressIndicator: isLoading,
          controller: controller,
        ),
      ],
    );
  }

  Widget _buildPartDetailsRow() {
    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                        _buildNumericTextField(
                          widget.controller
                                  .isInvalidFields['editPartQuantity'] ??
                              false,
                          widget.controller.errorMessages['editPartQuantity'] ??
                              '',
                          'editPartQuantity',
                          'editPartQuantity',
                          titleText: LocaleKeys.addDirectSale_part_quantity.tr,
                          controller: _quantityController,
                        )
                      ])),
                  gapW24,
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                        _buildNumericTextField(
                          isSuffixIconRequired: false,
                          widget.controller
                                  .isInvalidFields['editPartCostPerUnit'] ??
                              false,
                          widget.controller
                                  .errorMessages['editPartCostPerUnit'] ??
                              '',
                          'editPartCostPerUnit',
                          'edit',
                          titleText: LocaleKeys.addDirectSale_cost_per_unit.tr,
                          controller: _costController,
                          showPrefixSymbol: true,
                        )
                      ])),
                ],
              )
            ],
          ),
        ),
        gapW24,
        Expanded(
          child: _buildNumericTextField(
            isSuffixIconRequired: false,
            widget.controller.isInvalidFields['editSellPerUnit'] ?? false,
            widget.controller.errorMessages['editSellPerUnit'] ?? '',
            'editSellPerUnit',
            'edit',
            titleText: LocaleKeys.addDirectSale_sell_per_unit.tr,
            controller: _sellController,
            showPrefixSymbol: true,
          ),
        ),
      ],
    );
  }

  Widget _buildNumericTextField(
    bool isInvalid,
    String errorMessage,
    String fieldName,
    String fieldPrefix, {
    required String titleText,
    required TextEditingController controller,
    bool showPrefixSymbol = false,
    bool isSuffixIconRequired = false,
    double? totalPrice,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        GenericNumericTextField(
            titleText: titleText,
            titleFontSize: 13,
            textAlign: TextAlign.start,
            hintText: LocaleKeys.common_default_value.tr,
            height: 32.0,
            textFontSize: 13.0,
            isSuffixIconRequired: isSuffixIconRequired,
            isReadOnly: true,
            showPrefixSymbol: showPrefixSymbol,
            controller: controller,
            isInvalid: isInvalid,
            errorText: errorMessage,
            onChanged: (value) {
              double? totalSell;
              if (fieldName == 'editDiscount') {
                totalSell = widget.part.partQuantity * widget.part.sellPerUnit;
              }
              widget.controller.validateInput(fieldName, fieldPrefix, value,
                  minValue: 0,
                  emptyMessage: 'Please enter a value.',
                  invalidMessage: 'Value cannot be less than',
                  totalPrice: totalSell);
            }),
      ],
    );
  }

  Widget _buildDiscountAndTaxRow() {
    return Row(
      children: <Widget>[
        Expanded(
          child: _buildNumericTextField(
            isSuffixIconRequired: false,
            widget.controller.isInvalidFields['editDiscount'] ?? false,
            widget.controller.errorMessages['editDiscount'] ?? '',
            'editDiscount',
            'edit',
            titleText: LocaleKeys.addDirectSale_discounted_by.tr,
            controller: _discountedByController,
            showPrefixSymbol: true,
          ),
        ),
        gapW24,
        Expanded(
          child: _buildSearchSelectTextField(
              key: _selectEditTaxRateKey,
              titleText: LocaleKeys.addDirectSale_tax_rate.tr,
              controller: _selectTaxRateController,
              isLoading: widget.controller.isLoadingEditTaxRate.value,
              required: false,
              onPressed: () async {
                // Check if taxRates is already populated
                if (widget.controller.taxRates.isNotEmpty) {
                  // Show the overlay if the tax rates are already loaded
                  _showOverlay(
                      _selectEditTaxRateKey, widget.controller.taxRates);
                } else {
                  // Fetch tax rates if the list is empty
                  await widget.controller
                      .fetchTaxRates(widget.controller.isLoadingEditTaxRate);

                  // Check again after fetching if the tax rates list is populated
                  if (widget.controller.taxRates.isNotEmpty) {
                    _showOverlay(
                        _selectEditTaxRateKey, widget.controller.taxRates);
                  } else {
                    showSnackBar(description: 'No Tax Rate Exist');
                  }
                }
              }
              // onPressed: () =>
              //     _showOverlay(_selectEditTaxRateKey, widget.controller.taxRates),
              ),
        ),
      ],
    );
  }

  void _onQuantityChange() {
    widget.part.partQuantity =
        double.tryParse(_quantityController.text) ?? widget.part.partQuantity;
  }

  void _onUpdateName() {
    widget.part.partName = _partNameTextEditingController.text;
  }

  void _onCostChange() {
    widget.part.costPerUnit =
        double.tryParse(_costController.text) ?? widget.part.costPerUnit;
  }

  void _onSellChange() {
    widget.part.sellPerUnit =
        double.tryParse(_sellController.text) ?? widget.part.sellPerUnit;
  }

  void _onDiscountChange() {
    widget.part.discountedBy = double.tryParse(_discountedByController.text) ??
        widget.part.discountedBy;
  }

  void _onPartChange() {
    widget.part.partEntity =
        widget.controller.currentPart ?? widget.controller.currentPart;
    widget.part.partName = widget.controller.currentPart!.description;
  }

  void _onLibraryChange() {
    widget.part.partLibraryEntity = widget.controller.currentLibraryPart ??
        widget.controller.currentLibraryPart;
  }

  void _onTaxRateChange() {
    widget.part.taxRateEntity =
        widget.controller.currentTaxRate ?? widget.controller.currentTaxRate;
  }

  void _onEditPartSwitchChange(bool switchState) {
    widget.part.usePartFromLibrary = switchState;
    if (!widget.part.usePartFromLibrary) {
      widget.part.partName = widget.controller.description.value;
      widget.part.partEntity = null;
      widget.part.partLibraryEntity = null;
    } else {
      _selectPartController.text = '';
      _selectLibraryController.text = '';
    }
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _costController.dispose();
    _discountedByController.dispose();

    _selectPartController.dispose();
    _selectLibraryController.dispose();
    _selectTaxRateController.dispose();
    super.dispose();
  }

  void showDeleteOverlay(
      BuildContext context, GlobalKey buttonKey, VoidCallback onDeletePressed) {
    // Remove any existing overlay
    removeDeleteOverlay();

    final RenderBox renderBox =
        buttonKey.currentContext?.findRenderObject() as RenderBox;
    final Offset buttonPosition =
        renderBox.localToGlobal(Offset.zero); // Get button's global position

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 0,
        left: 0,
        right: 0,
        bottom: 0,
        child: GestureDetector(
          onTap: () {
            removeDeleteOverlay();
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              // Semi-transparent background
              Container(
                color: Colors.black.withOpacity(0.5),
              ),
              Positioned(
                top: buttonPosition.dy - 90,
                left: buttonPosition.dx - 190,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        AppText.primary(
                          LocaleKeys.addDirectSale_delete_this_part.tr,
                          fontWeight: FontWeightType.regular,
                          fontSize: 13.0,
                          textAlign: TextAlign.center,
                        ),
                        gapH12,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            PrimaryButton(
                                title: LocaleKeys.txtCancel_txt_cancel.tr,
                                height: 32.0,
                                width: 80.0,
                                fontSize: 14.0,
                                fontWeight: FontWeightType.regular,
                                color: AppColors.greyFEF,
                                textColor: AppColors.todoDesc,
                                radius: 4,
                                onPressed: () {
                                  removeDeleteOverlay();
                                }),
                            gapW12,
                            PrimaryButton(
                                title: LocaleKeys.txtDelete_txt_delete.tr,
                                height: 32.0,
                                width: 80.0,
                                fontSize: 14.0,
                                fontWeight: FontWeightType.regular,
                                color: AppColors.red513,
                                textColor: AppColors.white,
                                radius: 4,
                                onPressed: () {
                                  removeDeleteOverlay();
                                  onDeletePressed();
                                }),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -9, // Positioning the triangle just outside the box
                left: 12, // Adjust left to align with the box
                child: CustomPaint(
                  size: const Size(18, 9),
                  painter: TrianglePainter(), // Custom triangle at the bottom
                ),
              ),
            ],
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void removeDeleteOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  void _showOverlay(GlobalKey buttonKey, List<DropDownItem> items) {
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
            onItemSelect: (selectedItem) {
              if (selectedItem.model is PartLibraryEntity) {
                PartLibraryEntity partLibraryEntity =
                    selectedItem.model as PartLibraryEntity;
                _selectLibraryController.text = partLibraryEntity.description;
                widget.controller.currentLibraryPart = partLibraryEntity;
                _onLibraryChange();
                widget.controller.editPartsLibraryId.value =
                    partLibraryEntity.id.toString();
                if (!(partLibraryEntity.id ==
                    widget.controller.currentPart?.id)) {
                  widget.controller.currentPart = null;
                  _selectPartController.text = '';
                  widget.controller.partsFromLibrary.clear();
                }
                widget.controller.isInvalidFields['editPartLibrary'] = false;
                widget.controller.errorMessages['editPartLibrary'] = '';
              }
              if (selectedItem.model is PartEntity) {
                PartEntity partEntity = selectedItem.model as PartEntity;
                _selectPartController.text = partEntity.description;
                widget.controller.currentPart = partEntity;
                _onPartChange();
                widget.controller.isInvalidFields['editPart'] = false;
                widget.controller.errorMessages['editPart'] = '';
              }
              if (selectedItem.model is TaxRateEntity) {
                TaxRateEntity taxRateEntity =
                    selectedItem.model as TaxRateEntity;
                widget.controller.currentTaxRate = taxRateEntity;
                widget.controller
                    .setEditTaxRateValue(taxRateEntity.value ?? 0.0);
                _selectTaxRateController.text = taxRateEntity.description;
                _onTaxRateChange();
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

  void isShowPartName(bool showPartNameEditField, bool showName) {
    setState(() {
      widget.controller.showPartNameField.value = showPartNameEditField;
      widget.controller.showPartName.value = showName;
    });
  }
}
