import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/config/app_icon.dart';
import 'package:direct_sale/app/utils/app_extensions.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/app/utils/string_extension.dart';
import 'package:direct_sale/domain/entity/invoice_detail_entity.dart';
import 'package:direct_sale/domain/entity/invoice_line_entity.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/invoice_detail/invoice_detail_controller.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:direct_sale/presentation/widgets/button/border_button.dart';
import 'package:direct_sale/presentation/widgets/button/left_icon_button.dart';
import 'package:direct_sale/presentation/widgets/textfield/form_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/services/app_get_view_stateful.dart';
import '../home/custom_widget/send_email_dialog.dart';
import '../widgets/textfield/datetime_textfield.dart';

class InvoiceDetailPage extends GetStatefulWidget<InvoiceDetailController> {
  const InvoiceDetailPage(
      {this.invoiceNumber, this.invoiceId, this.onDeleteInvoice, super.key});

  final String? invoiceNumber;
  final String? invoiceId;
  final VoidCallback? onDeleteInvoice;

  @override
  State<InvoiceDetailPage> createState() => _InvoicePageState();
}

class _InvoicePageState extends State<InvoiceDetailPage> {
  InvoiceDetailController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    if (widget.invoiceId != null && widget.invoiceNumber != null) {
      controller.loadInvoiceData(widget.invoiceId);
    }
  }

  /// Text editing controller
  TextEditingController get _invoiceDateRaisedTextEditingController =>
      controller.invoiceDateRaisedTextEditingController;

  TextEditingController get _customerOrderNumberTextEditingController =>
      controller.customerOrderNumberTextEditingController;

  TextEditingController get _invoiceHeaderTextEditingController =>
      controller.invoiceHeaderTextEditingController;

  TextEditingController get _accountNumberTextEditingController =>
      controller.accountNumberTextEditingController;

  TextEditingController get _termsTextEditingController =>
      controller.termsTextEditingController;

  TextEditingController get _notesTextEditingController =>
      controller.notesTextEditingController;

  ScrollController get _scrollController => controller.scrollController;

  ScrollController get _childScrollView => controller.dataTableScrollController;

  InvoiceDetailEntity get _invoiceEntity =>
      controller.invoiceEntity.value ?? InvoiceDetailEntity();

  List<InvoiceLineEntity> get _invoiceLineEntity =>
      controller.invoiceLineEntity;

  /// Error text
  String? get _invoiceDateRaisedErrorText =>
      controller.invoiceDateRaisedErrorText.value;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.white,
        bottomNavigationBar: controller.isChanged.value
            ? SizedBox(
                height: 64.0,
                child: Column(
                  children: <Widget>[
                    /// Save invoice and cancel invoice button
                    const Divider(
                      color: AppColors.greyCCC,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        SizedBox(
                          width: 80.0,
                          child: BorderButton(
                            title: LocaleKeys.txtCancel_txt_cancel.tr,
                            textColor: AppColors.black333,
                            color: AppColors.greyFEF,
                            onPressed: () {
                              controller.onRevertChanges();
                            },
                          ),
                        ),
                        gapW8,
                        Container(
                          margin: const EdgeInsets.only(right: 24.0),
                          width: 80.0,
                          child: BorderButton(
                            title: LocaleKeys.txtSave_txt_save.tr,
                            textColor: AppColors.grey96,
                            onPressed: () async {
                              controller.onSaved(context);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            : null,
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Container(
            margin: const EdgeInsets.only(left: 24.0, top: 16.0, right: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                /// invoice route name
                _buildInvoiceRouteName(),
                gapH8,
                AppText.body(
                  getValueDisplay(_invoiceEntity.invoiceNumber),
                  fontSize: 24.0,
                  color: AppColors.black333,
                  fontFamily: FontFamilyType.openSan,
                  fontWeight: FontWeightType.bold,
                ),
                gapH24,

                /// invoice summary
                AppText.body(
                  LocaleKeys.txtSummary_txt_summary.tr,
                  fontSize: 16.0,
                  color: AppColors.black333,
                  fontFamily: FontFamilyType.openSan,
                  fontWeight: FontWeightType.semiBold,
                ),
                gapH12,
                _invoiceSummaryDetail(),
                gapH24,

                /// invoice items
                AppText.body(
                  LocaleKeys.txtItems_txt_items.tr,
                  fontSize: 16.0,
                  color: AppColors.black333,
                  fontFamily: FontFamilyType.openSan,
                  fontWeight: FontWeightType.semiBold,
                ),
                gapH12,
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFCCCCCC),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(3.0),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final width =
                                MediaQuery.of(context).size.width * 0.3;
                            return Scrollbar(
                              controller: _childScrollView,
                              thumbVisibility: true,
                              scrollbarOrientation: ScrollbarOrientation.bottom,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                controller: _childScrollView,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minWidth: constraints.maxWidth,
                                  ),
                                  child: DataTable(
                                    headingRowHeight: 40.0,
                                    headingRowColor:
                                        WidgetStateColor.resolveWith(
                                            (states) => AppColors.greyFEF),
                                    dataRowMinHeight: 48.0,
                                    dataRowMaxHeight: 48.0,
                                    columns: <DataColumn>[
                                      _invoiceDataColumn(
                                        LocaleKeys
                                            .txtDescription_txt_description,
                                        width: width,
                                        alignCenter: false,
                                      ),
                                      _invoiceDataColumn(
                                        LocaleKeys
                                            .txtNominalCode_txt_nominal_code,
                                      ),
                                      _invoiceDataColumn(
                                        LocaleKeys.txtPrice_txt_price,
                                      ),
                                      _invoiceDataColumn(
                                        LocaleKeys.txtQuantity_txt_quantity,
                                      ),
                                      _invoiceDataColumn(
                                        LocaleKeys.txtDiscount_txt_discount,
                                      ),
                                      _invoiceDataColumn(
                                        LocaleKeys.txtVat_txt_vat,
                                      ),
                                      _invoiceDataColumn(
                                        LocaleKeys.txtTotal_txt_total,
                                      ),
                                    ],
                                    rows: _invoiceLineEntity.map(
                                      (item) {
                                        return DataRow(
                                          cells: <DataCell>[
                                            _invoiceDataCell(
                                              '${item.description}',
                                              AppColors.green8DB,
                                              width: width,
                                              alignCenter: false,
                                              onTap: () {
                                                controller
                                                    .onInvoiceLineDescriptionTap(
                                                        item);
                                              },
                                            ),
                                            _invoiceDataCell(
                                              '${item.nominalCode}',
                                              AppColors.todoTitle,
                                            ),
                                            _invoiceDataCell(
                                              item.sellPerUnit
                                                  .toCurrency(symbol: '£'),
                                              AppColors.todoTitle,
                                            ),
                                            _invoiceDataCell(
                                              '${item.qty?.toDouble().toStringAsFixed(2)}',
                                              AppColors.todoTitle,
                                            ),
                                            _invoiceDataCell(
                                              item.discountAmount
                                                  .toCurrency(symbol: '£'),
                                              AppColors.todoTitle,
                                            ),
                                            _invoiceDataCell(
                                              '${item.vatRate?.toDouble().toPercent()}',
                                              AppColors.todoTitle,
                                            ),
                                            _invoiceDataCell(
                                              item.total
                                                  .toCurrency(symbol: '£'),
                                              AppColors.todoTitle,
                                            ),
                                          ],
                                        );
                                      },
                                    ).toList(),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                /// Invoice Notes
                gapH16,
                AppText.body(
                  LocaleKeys.txtNotes_txt_notes.tr,
                  fontSize: 13.0,
                  color: AppColors.todoTitle,
                  fontFamily: FontFamilyType.openSan,
                  fontWeight: FontWeightType.semiBold,
                ),

                gapH8,
                LayoutBuilder(
                  builder: (context, constraints) {
                    double screenWidth = constraints.maxWidth;
                    bool isSmallDevice = screenWidth < 600;
                    bool isMediumDevice =
                        screenWidth >= 600 && screenWidth < 1024;
                    if (Get.isDialogOpen == true) {
                      Get.back();
                    }
                    return isSmallDevice
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                constraints: BoxConstraints(
                                  minWidth: screenWidth * 0.9,
                                  maxWidth: screenWidth * 0.9,
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.multiline,
                                  maxLines: 5,
                                  onChanged: (customerOrderNumber) {
                                    controller.checkForChanges();
                                  },
                                  controller: _notesTextEditingController,
                                  decoration: InputDecoration(
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                      borderSide: const BorderSide(
                                        color: AppColors.black0E0,
                                        width: 1.0,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                      borderSide: const BorderSide(
                                        color: AppColors.black0E0,
                                        width: 1.0,
                                      ),
                                    ),
                                    isDense: true,
                                    hintText: ''.tr,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16.0),
                              Container(
                                constraints: BoxConstraints(
                                  minWidth: screenWidth * 0.9,
                                  maxWidth: screenWidth * 0.9,
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24.0, vertical: 16.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.0),
                                  color: AppColors.greyFEF,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    AppText.body(
                                      LocaleKeys.txtTotal_txt_total.tr,
                                      fontSize: 16.0,
                                      color: AppColors.black333,
                                      fontFamily: FontFamilyType.openSan,
                                      fontWeight: FontWeightType.semiBold,
                                    ),
                                    gapH12,
                                    const Divider(
                                      color: AppColors.greyCCC,
                                    ),
                                    gapH12,
                                    _invoiceCalculationRow(
                                        LocaleKeys.txtSubtotal_txt_subtotal,
                                        _invoiceEntity.subtotal
                                            .toCurrency(symbol: '£')),
                                    gapH8,
                                    _invoiceCalculationRow(
                                        LocaleKeys
                                            .txtCostLineDiscount_txt_cost_line_discount,
                                        _invoiceEntity.discountAmount
                                            .toCurrency(symbol: '£')),
                                    gapH8,
                                    _invoiceCalculationRow(
                                        LocaleKeys
                                            .txtTotalExcludingVat_txt_total_excluding_vat,
                                        _invoiceEntity.totalExcludeVAT
                                            .toCurrency(symbol: '£')),
                                    gapH8,
                                    _invoiceCalculationRow(
                                      LocaleKeys.txtVatAmount_txt_vat_amount,
                                      _invoiceEntity.vatAmount
                                          .toCurrency(symbol: '£'),
                                    ),
                                    gapH8,
                                    _invoiceCalculationRow(
                                      LocaleKeys.txtGrandTotal_txt_grand_total,
                                      _invoiceEntity
                                          .getTotalIncludingVAT()
                                          .toCurrency(symbol: '£'),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        : isMediumDevice
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                    constraints: BoxConstraints(
                                      minWidth: screenWidth * 0.4,
                                      maxWidth: screenWidth * 0.6,
                                    ),
                                    child: TextFormField(
                                      keyboardType: TextInputType.multiline,
                                      maxLines: 5,
                                      onChanged: (customerOrderNumber) {
                                        controller.checkForChanges();
                                      },
                                      controller: _notesTextEditingController,
                                      decoration: InputDecoration(
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(4.0),
                                          borderSide: const BorderSide(
                                            color: AppColors.black0E0,
                                            width: 1.0,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(4.0),
                                          borderSide: const BorderSide(
                                            color: AppColors.black0E0,
                                            width: 1.0,
                                          ),
                                        ),
                                        isDense: true,
                                        hintText: ''.tr,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16.0),
                                  Container(
                                    constraints: BoxConstraints(
                                      minWidth: screenWidth * 0.4,
                                      maxWidth: screenWidth * 0.6,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24.0, vertical: 16.0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.0),
                                      color: AppColors.greyFEF,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        AppText.body(
                                          LocaleKeys.txtTotal_txt_total.tr,
                                          fontSize: 16.0,
                                          color: AppColors.black333,
                                          fontFamily: FontFamilyType.openSan,
                                          fontWeight: FontWeightType.semiBold,
                                        ),
                                        gapH12,
                                        const Divider(
                                          color: AppColors.greyCCC,
                                        ),
                                        gapH12,
                                        _invoiceCalculationRow(
                                            LocaleKeys.txtSubtotal_txt_subtotal,
                                            _invoiceEntity.subtotal
                                                .toCurrency(symbol: '£')),
                                        gapH8,
                                        _invoiceCalculationRow(
                                            LocaleKeys
                                                .txtCostLineDiscount_txt_cost_line_discount,
                                            _invoiceEntity.discountAmount
                                                .toCurrency(symbol: '£')),
                                        gapH8,
                                        _invoiceCalculationRow(
                                          LocaleKeys
                                              .txtTotalExcludingVat_txt_total_excluding_vat,
                                          _invoiceEntity.totalExcludeVAT
                                              .toCurrency(symbol: '£'),
                                        ),
                                        gapH8,
                                        _invoiceCalculationRow(
                                          LocaleKeys
                                              .txtVatAmount_txt_vat_amount,
                                          _invoiceEntity.vatAmount
                                              .toCurrency(symbol: '£'),
                                        ),
                                        gapH8,
                                        _invoiceCalculationRow(
                                          LocaleKeys
                                              .txtGrandTotal_txt_grand_total,
                                          _invoiceEntity
                                              .getTotalIncludingVAT()
                                              .toCurrency(symbol: '£'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Flexible(
                                    child: LayoutBuilder(
                                      builder: (context, constraints) {
                                        double screenWidth =
                                            constraints.maxWidth;
                                        return Container(
                                          constraints: BoxConstraints(
                                            minWidth: screenWidth * 0.4,
                                            // 30% of the screen width
                                            maxWidth: screenWidth *
                                                0.9, // 80% of the screen width
                                          ),
                                          child: TextFormField(
                                            keyboardType:
                                                TextInputType.multiline,
                                            maxLines: 5,
                                            onChanged: (customerOrderNumber) {
                                              controller.checkForChanges();
                                            },
                                            controller:
                                                _notesTextEditingController,
                                            decoration: InputDecoration(
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                borderSide: const BorderSide(
                                                  color: AppColors.black0E0,
                                                  width: 1.0,
                                                ),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                borderSide: const BorderSide(
                                                  color: AppColors.black0E0,
                                                  width: 1.0,
                                                ),
                                              ),
                                              isDense: true,
                                              hintText: ''.tr,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  Flexible(
                                    child: LayoutBuilder(
                                      builder: (context, constraints) {
                                        double screenWidth =
                                            constraints.maxWidth;
                                        return Container(
                                          constraints: BoxConstraints(
                                            minWidth: screenWidth * 0.4,
                                            // 30% of the screen width
                                            maxWidth: screenWidth *
                                                0.6, // 50% of the screen width
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 24.0, vertical: 16.0),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            color: AppColors.greyFEF,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              AppText.body(
                                                LocaleKeys
                                                    .txtTotal_txt_total.tr,
                                                fontSize: 16.0,
                                                color: AppColors.black333,
                                                fontFamily:
                                                    FontFamilyType.openSan,
                                                fontWeight:
                                                    FontWeightType.semiBold,
                                              ),
                                              gapH12,
                                              const Divider(
                                                color: AppColors.greyCCC,
                                              ),
                                              gapH12,
                                              _invoiceCalculationRow(
                                                  LocaleKeys
                                                      .txtSubtotal_txt_subtotal,
                                                  _invoiceEntity.subtotal
                                                      .toCurrency(symbol: '£')),
                                              gapH8,
                                              _invoiceCalculationRow(
                                                  LocaleKeys
                                                      .txtCostLineDiscount_txt_cost_line_discount,
                                                  _invoiceEntity.discountAmount
                                                      .toCurrency(symbol: '£')),
                                              gapH8,
                                              _invoiceCalculationRow(
                                                  LocaleKeys
                                                      .txtTotalExcludingVat_txt_total_excluding_vat,
                                                  _invoiceEntity.totalExcludeVAT
                                                      .toCurrency(symbol: '£')),
                                              gapH8,
                                              _invoiceCalculationRow(
                                                  LocaleKeys
                                                      .txtVatAmount_txt_vat_amount,
                                                  _invoiceEntity.vatAmount
                                                      .toCurrency(symbol: '£')),
                                              gapH8,
                                              _invoiceCalculationRow(
                                                LocaleKeys
                                                    .txtGrandTotal_txt_grand_total,
                                                _invoiceEntity
                                                    .getTotalIncludingVAT()
                                                    .toCurrency(symbol: '£'),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              );
                  },
                ),
                const SizedBox(
                  height: 156.0,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Invoice Route Name
  Widget _buildInvoiceRouteName() {
    String? invoiceNumber = "";

    if (_invoiceEntity.invoiceNumber != null &&
        _invoiceEntity.invoiceNumber?.isNotEmpty == true) {
      invoiceNumber = " / ${_invoiceEntity.invoiceNumber ?? ""}";
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Expanded(
          child: RichText(
            text: TextSpan(
              children: <TextSpan>[
                TextSpan(
                  text: AppText.primary(
                    LocaleKeys.directSaleList_all_invoices.tr,
                  ).text,
                  style: TextStyle(
                    fontSize: 13.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black333,
                    fontFamily: FontFamilyType.openSan.name(),
                  ),
                ),
                TextSpan(
                  text: AppText.primary(invoiceNumber).text,
                  style: TextStyle(
                    fontSize: 13.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.green9A5,
                    fontFamily: FontFamilyType.openSan.name(),
                  ),
                ),
              ],
            ),
          ),
        ),
        gapW8,
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            LeftIconButton(
              onPressed: () async {
                await controller.printInvoice();
              },
              padding: const EdgeInsets.only(left: 15.0, right: 12.0),
              icon: Icons.print,
              title: LocaleKeys.txtPrint_txt_print.tr,
              height: 32.0,
              fontSize: 14.0,
              borderColor: AppColors.greyFEF,
              textColor: AppColors.black333,
              iconColor: AppColors.black333,
              fontWeightType: FontWeightType.regular,
              color: AppColors.greyFEF,
            ),
            gapW12,
            LeftIconButton(
              onPressed: () async {
                await showDialog(
                  context: context,
                  builder: (BuildContext cxt) {
                    return SendEmailDialog(
                      sendEmailParam: controller.sendEmailParam,
                      onAddEmails: (emails) {
                        controller.onAddEmail(emails);
                      },
                      onSendEmail: () {
                        controller.sendEmail(context);
                      },
                    );
                  },
                );
              },
              padding: const EdgeInsets.only(left: 15.0, right: 12.0),
              icon: Icons.email,
              title: 'Email',
              height: 32.0,
              fontSize: 14.0,
              borderColor: AppColors.greyFEF,
              textColor: AppColors.black333,
              iconColor: AppColors.black333,
              fontWeightType: FontWeightType.regular,
              color: AppColors.greyFEF,
            ),
            gapW12,
            LeftIconButton(
              onPressed: () async {
                await controller.downloadInvoice();
              },
              padding: const EdgeInsets.only(left: 17.0, right: 12.0),
              icon: Icons.download,
              title: LocaleKeys.txtDownload_txt_download.tr,
              height: 32.0,
              fontSize: 14.0,
              fontWeightType: FontWeightType.regular,
              borderColor: AppColors.greyFEF,
              textColor: AppColors.black333,
              iconColor: AppColors.black333,
              color: AppColors.greyFEF,
            ),
            gapW12,
            GestureDetector(
              onTap: () {
                showDeleteInvoiceDialog();
              },
              child: Container(
                height: 32.0,
                width: 32.0,
                key: controller.buttonKey,
                decoration: BoxDecoration(
                  color: AppColors.greyFEF,
                  borderRadius: BorderRadius.circular(4.0),
                ),
                child: const Icon(Icons.more_vert, color: AppColors.black333),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// invoice summary detail
  Widget _invoiceSummaryDetail() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppText.primary(
                    LocaleKeys.txtInvoiceAddress_txt_invoice_address.tr,
                    fontSize: 13.0,
                    fontWeight: FontWeightType.semiBold,
                    fontFamily: FontFamilyType.openSan,
                    color: AppColors.todoTitle,
                  ),
                  gapW8,
                  InkWell(
                    child: AppIcon.icEditInvoice.widget(),
                    onTap: () {
                      controller.showInvoiceAddressDialog(
                          isDeleteOrEdit: false, onDeleted: (_) {});
                    },
                  ),
                ],
              ),
              AppText.primary(
                textAlign: TextAlign.start,
                ((controller.selectedName.value == null ||
                        controller.selectedName.value?.isEmpty == true)
                    ? getValueDisplay(_invoiceEntity.customerName)
                    : getValueDisplay(controller.selectedName.value)),
                fontSize: 13.0,
                color: AppColors.todoTitle,
                fontWeight: FontWeightType.regular,
                fontFamily: FontFamilyType.openSan,
              ),
              AppText.primary(
                textAlign: TextAlign.start,
                ((controller.selectedAddress.value == null ||
                        controller.selectedAddress.value?.isEmpty == true)
                    ? getValueDisplay(_invoiceEntity.invoiceAddress)
                    : getValueDisplay(controller.selectedAddress.value)),
                fontSize: 13.0,
                color: AppColors.todoTitle,
                fontWeight: FontWeightType.regular,
                fontFamily: FontFamilyType.openSan,
              ),
              gapH12,
              DateTimeTextField(
                controller: _invoiceDateRaisedTextEditingController,
                titleText: LocaleKeys.txtDateRaised_txt_date_raised.tr,
                hintText: 'dd/MM/yyyy',
                errorText: _invoiceDateRaisedErrorText,
                onSelectPressed: () {
                  controller.showInvoiceRaisedDate();
                },
                onClearDateTime: () {
                  controller.clearSelectedDate();
                },
                height: _invoiceDateRaisedErrorText != null ? 65 : 32,
                isRequired: true,
                isCanClear: true,
              ),
              gapH12,
              FormTextField(
                controller: _customerOrderNumberTextEditingController,
                titleText: LocaleKeys
                    .txtCustomerOrderNumber_txt_customer_order_number.tr,
                textInputType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  AccountNumberFormatter(withSpaces: false),
                ],
                onChanged: (customerOrderNumber) {
                  controller.checkForChanges();
                },
              ),
              gapH12,
              FormTextField(
                controller: _invoiceHeaderTextEditingController,
                titleText: LocaleKeys.txtInvoiceHeader_txt_invoice_header.tr,
                textInputType: TextInputType.text,
                onChanged: (invoiceHeader) {
                  controller.checkForChanges();
                },
              ),
            ],
          ),
        ),
        gapW24,
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppText.primary(
                    LocaleKeys.txtSiteAddress_txt_site_address.tr,
                    fontSize: 13.0,
                    color: AppColors.todoTitle,
                    fontWeight: FontWeightType.semiBold,
                    fontFamily: FontFamilyType.openSan,
                  ),
                  gapW8,
                ],
              ),
              AppText.primary(
                textAlign: TextAlign.start,
                getValueDisplay(_invoiceEntity.siteName).tr,
                fontSize: 13.0,
                color: AppColors.todoTitle,
                fontWeight: FontWeightType.regular,
                fontFamily: FontFamilyType.openSan,
              ),
              AppText.primary(
                textAlign: TextAlign.start,
                getValueDisplay(_invoiceEntity.siteAddress).tr,
                fontSize: 13.0,
                color: AppColors.todoTitle,
                fontWeight: FontWeightType.regular,
                fontFamily: FontFamilyType.openSan,
              ),
              gapH12,
              AppText.primary(
                LocaleKeys.txtRaisedBy_txt_raised_by.tr,
                fontSize: 13.0,
                color: AppColors.todoTitle,
                fontWeight: FontWeightType.semiBold,
                fontFamily: FontFamilyType.openSan,
              ),
              AppText.primary(
                getValueDisplay(_invoiceEntity.raisedBy).tr,
                fontSize: 13.0,
                color: AppColors.todoTitle,
                fontWeight: FontWeightType.regular,
                fontFamily: FontFamilyType.openSan,
              ),
              gapH34,
              FormTextField(
                titleText: LocaleKeys.txtAccountNumber_txt_account_number.tr,
                textInputType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  AccountNumberFormatter(withSpaces: true),
                ],
                controller: _accountNumberTextEditingController,
                onChanged: (accountNumber) {
                  controller.checkForChanges();
                },
              ),
              gapH12,
              FormTextField(
                titleText: LocaleKeys.txtTerms_txt_terms.tr,
                controller: _termsTextEditingController,
                textInputType: TextInputType.text,
                onChanged: (terms) {
                  controller.checkForChanges();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// invoice data cell
  DataCell _invoiceDataCell(String text, Color color,
      {bool alignCenter = true, double width = 0.0, Function()? onTap}) {
    return DataCell(
      alignCenter
          ? AppText.primary(
              text.tr,
              color: color,
              fontSize: 13.0,
              fontFamily: FontFamilyType.openSan,
              fontWeight: FontWeightType.regular,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            )
          : ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: width, // 30% of screen width
                minWidth: width, // 30% of screen width
              ),
              child: InkWell(
                onTap: () async {
                  await HapticFeedback.lightImpact();
                  onTap?.call();
                },
                child: AppText.primary(
                  text.tr,
                  color: color,
                  fontSize: 13.0,
                  fontFamily: FontFamilyType.openSan,
                  fontWeight: FontWeightType.regular,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ),
    );
  }

  /// invoice data column
  DataColumn _invoiceDataColumn(String labelText,
      {bool alignCenter = true, double width = 0.0}) {
    return DataColumn(
        label: alignCenter
            ? AppText.primary(
                labelText.tr,
                fontSize: 13.0,
                fontFamily: FontFamilyType.openSan,
                fontWeight: FontWeightType.semiBold,
                color: AppColors.todoTitle,
              )
            : ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: width, // 30% of screen width
                  minWidth: width, // 30% of screen width
                ),
                child: AppText.primary(
                  labelText.tr,
                  fontSize: 13.0,
                  fontFamily: FontFamilyType.openSan,
                  fontWeight: FontWeightType.semiBold,
                  color: AppColors.todoTitle,
                ),
              ));
  }

  /// build labeled value row
  Widget _invoiceCalculationRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          flex: 4,
          child: AppText.body(
            label.tr,
            fontSize: 13.0,
            color: AppColors.todoTitle,
            fontFamily: FontFamilyType.openSan,
            fontWeight: FontWeightType.semiBold,
          ),
        ),
        Expanded(
          child: AppText.body(
            value.tr,
            fontSize: 13.0,
            color: AppColors.todoTitle,
            fontFamily: FontFamilyType.openSan,
            fontWeight: FontWeightType.regular,
          ),
        ),
      ],
    );
  }

  /// pop up to delete the invoice
  void showDeleteInvoiceDialog() {
    RenderBox renderBox =
        controller.buttonKey.currentContext!.findRenderObject() as RenderBox;
    Offset position = renderBox.localToGlobal(Offset.zero);
    Size size = renderBox.size;

    double screenWidth = Get.width;
    // Set the dialog width
    double dialogWidth = 210.0;

    double leftPosition = position.dx;
    if (leftPosition + dialogWidth > screenWidth) {
      leftPosition =
          screenWidth - dialogWidth; // Add padding from the screen edge
    }

    Get.dialog(
      barrierColor: Colors.transparent,
      Stack(
        children: [
          Positioned(
            left: leftPosition + 16.0,
            top: position.dy + size.height - 18.0,
            child: Material(
              color: Colors.transparent,
              child: SizedBox(
                width: dialogWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Container(
                    width: dialogWidth,
                    height: 44.0,
                    padding: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      color: AppColors.offWhite,
                      borderRadius: BorderRadius.circular(4.0),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: AppColors.greyCCC.withOpacity(0.5),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset:
                              const Offset(0, 3), // changes position of shadow
                        ),
                      ],
                    ),
                    child: LeftIconButton(
                      onPressed: () async {
                        Get.back();
                        await controller.showInvoiceAddressDialog(
                            isDeleteOrEdit: true,
                            onDeleted: (value) {
                              if (value != null && value == true) {
                                widget.onDeleteInvoice!();
                              }
                            });
                      },
                      icon: Icons.delete,
                      title: LocaleKeys.txtDeleteInvoice_txt_delete_invoice.tr,
                      height: 36.0,
                      fontSize: 13.0,
                      fontWeightType: FontWeightType.regular,
                      borderColor: AppColors.greyFEF,
                      textColor: AppColors.black333,
                      iconColor: AppColors.red,
                      color: AppColors.greyFEF,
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

  String getValueDisplay(String? value) {
    if (value == null || value.isEmpty) {
      return 'N/A';
    } else {
      return value.cleanText();
    }
  }
}
