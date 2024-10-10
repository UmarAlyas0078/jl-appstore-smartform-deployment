import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/config/app_constant.dart';
import 'package:direct_sale/app/utils/app_extensions.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/domain/entity/all_invoice_entity.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/all_sale/all_sale_controller.dart';
import 'package:direct_sale/presentation/home/custom_widget/date_filter_dropdown.dart';
import 'package:direct_sale/presentation/home/custom_widget/send_email_dialog.dart';
import 'package:direct_sale/presentation/home/custom_widget/setting_view.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:direct_sale/presentation/widgets/button/left_icon_button.dart';
import 'package:direct_sale/presentation/widgets/common/empty_data_widget.dart';
import 'package:direct_sale/presentation/widgets/textfield/search_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/app_get_view_stateful.dart';

class AllSalePage extends GetStatefulWidget<AllSaleController> {
  const AllSalePage({this.onNavigate, this.onDirectSale, super.key});

  // onNavigate is a function reference
  final void Function(String, String)? onNavigate; // Updated callback
  final void Function()? onDirectSale;

  @override
  State<AllSalePage> createState() => _AllSalePageState();
}

class _AllSalePageState extends State<AllSalePage> {
  AllSaleController get controller => widget.controller;

  /// All invoices data
  List<AllInvoiceEntity> get _allInvoiceData => controller.allInvoiceEntities;

  /// Controller
  TextEditingController get _searchController => controller.searchController;

  ScrollController get _scrollController => controller.scrollController;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader,
                gapH12,
                _buildSearchSection,
                gapH12,
                _buildFilterSection,
                gapH12,
                if (_allInvoiceData.isEmpty && _searchController.text.isEmpty) ...[
                  _emptyView
                ] else ...[
                  _buildListView,
                  _buildPaginationControls,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Empty View
  Widget get _emptyView {
    return Center(
      child: EmptyDataWidget(
        emptyButtonText: LocaleKeys.addDirectSales_add_Direct_Sales,
        callback: () {
          if (widget.onDirectSale != null) {
            widget.onDirectSale!();
          }
        },
      ),
    );
  }

  Widget get _buildHeader {
    return Row(
      children: [
        AppText.h3(
          LocaleKeys.allSales_add_Sales.tr,
          fontWeight: FontWeightType.bold,
        ),
        const Spacer(),
        LeftIconButton(
          height: 32,
          icon: Icons.print,
          title: LocaleKeys.print_print.tr,
          fontSize: 14,
          padding: const EdgeInsets.only(left: 14.0, right: 12.0),
          color: AppColors.grey95,
          borderColor: AppColors.grey95,
          textColor: AppColors.black333,
          iconColor: AppColors.black333,
          onPressed: () {},
        ),
        gapW12,
        LeftIconButton(
          height: 32,
          padding: const EdgeInsets.only(left: 14.0, right: 12.0),
          icon: Icons.exit_to_app,
          title: LocaleKeys.export_export.tr,
          fontSize: 14,
          color: AppColors.grey95,
          borderColor: AppColors.grey95,
          textColor: AppColors.black333,
          iconColor: AppColors.black333,
          onPressed: controller.exportInvoiceCsv,
        ),
        gapW12,
        LeftIconButton(
          height: 32,
          icon: Icons.add,
          padding: const EdgeInsets.only(left: 14.0, right: 12.0),
          title: LocaleKeys.addDirectSale_add_direct_sale.tr,
          fontSize: 14,
          color: AppColors.cyanShade30,
          textColor: AppColors.grey96,
          iconColor: AppColors.grey96,
          onPressed: () {
            if (widget.onDirectSale != null) {
              widget.onDirectSale!();
            }
          },
        ),
      ],
    );
  }

  Widget get _buildSearchSection {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.regular(
          LocaleKeys.searchInvoices_search_invoices.tr,
          fontSize: 13,
          color: AppColors.grey30,
          fontWeight: FontWeightType.semiBold,
        ),
        gapH4,
        SearchTextField(
          controller: _searchController,
          onFieldSubmitted: (value) {
            controller.onSubmitSearch(searchTerm: value);
          },
          height: 32,
          hintText: LocaleKeys.searchHint_search_hint.tr,
          prefixIcon: const Icon(Icons.search, color: AppColors.grey777),
          suffixIcon: _searchController.text.isNotEmpty
              ? InkWell(
                  onTap: () {
                    controller.onSubmitSearch(searchTerm: '');
                  },
                  child: const Icon(
                    Icons.clear,
                    color: AppColors.grey777,
                  ),
                )
              : null,
          textAlign: TextAlign.start,
          backgroundColor: AppColors.white,
        ),
      ],
    );
  }

  Widget get _buildFilterSection {
    return Row(
      children: [
        AppText.small(
          LocaleKeys.filterBy_filter_by.tr,
          fontSize: 13,
          color: AppColors.grey30,
        ),
        gapW12,
        Container(
          color: AppColors.grey95,
          height: 32,
          child: DateFilterDropdown(
            onSelect: () {
              controller.findAllInvoices();
            },
          ),
        ),
      ],
    );
  }

  Widget get _buildListView {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText.h3(
              '${controller.totalInvoices} ${LocaleKeys.invoices_invoices.tr}',
              fontSize: 16,
              fontWeight: FontWeightType.bold,
            ),
            const Spacer(),
            SettingView(() {
              controller.columnsVisibility.refresh();
            }),
          ],
        ),
        gapH12,
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.grey90,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(3.0),
          ),
          child: Row(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Scrollbar(
                      controller: _scrollController,
                      thumbVisibility: true,
                      scrollbarOrientation: ScrollbarOrientation.bottom,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: constraints.maxWidth,
                          ),
                          child: Obx(() {
                            // Wrap DataTable in Obx to make it reactive
                            return DataTable(
                              headingRowHeight: 40.0,
                              headingRowColor:
                                  WidgetStateColor.resolveWith((states) => AppColors.greyFEF),
                              dataRowMinHeight: 48.0,
                              dataRowMaxHeight: 48.0,
                              columns: _buildDataColumns,
                              // Reactive columns visibility
                              rows: _getCurrentPageRows,
                            );
                          }),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Function to build the list of DataColumns based on visibility
  List<DataColumn> get _buildDataColumns {
    List<DataColumn> columns = [];
    for (var column in controller.columnsVisibility) {
      if (column.isChecked.value) {
        columns.add(_invoiceDataColumn(column.name));
      }
    }
    columns.add(_invoiceDataColumn(''));
    return columns;
  }

  /// Invoice rows
  List<DataRow> get _getCurrentPageRows {
    return _allInvoiceData.map((item) {
      return DataRow(cells: _buildDataCells(item, context));
    }).toList();
  }

  /// Function to build the list of DataCells based on visibility
  List<DataCell> _buildDataCells(AllInvoiceEntity item, BuildContext parentContext) {
    List<DataCell> cells = [];
    final enableColumns =
        controller.columnsVisibility.where((name) => name.isChecked.value == true);
    for (var column in enableColumns) {
      String invoiceData;

      if (column.key == ConstantsAllSaleColumnKey.vatAmount) {
        invoiceData = item.getTotalIncludingVAT().toCurrency(symbol: '£');
      } else {
        invoiceData = item.toJson()[column.key].toString();
      }
      cells.add(
        _invoiceDataCell(
          invoiceData,
          item.invoiceId,
          column.key,
        ),
      );
    }
    cells.add(_buildActionsMenu(item, parentContext));
    return cells;
  }

  /// invoice data column
  DataColumn _invoiceDataColumn(String labelText) {
    return DataColumn(
      label: AppText.primary(
        labelText.tr,
        fontSize: 13.0,
        fontWeight: FontWeightType.semiBold,
        color: AppColors.todoTitle,
      ),
    );
  }

  /// Invoice data cell
  DataCell _invoiceDataCell(
    String invoiceNumber,
    String? invoiceId,
    String columnKey,
  ) {
    return DataCell(
      GestureDetector(
        onTap: () {
          if (widget.onNavigate != null && invoiceId != null) {
            widget.onNavigate!(invoiceNumber, invoiceId);
          }
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 470.0),
          child: AppText.primary(
            columnKey != ConstantsAllSaleColumnKey.dateRaised
                ? invoiceNumber.tr
                : invoiceNumber.toDateTime().toDateString(),
            color: columnKey != ConstantsAllSaleColumnKey.invoiceNumber
                ? AppColors.grey30
                : AppColors.green8DB,
            fontSize: 13.0,
            fontWeight: FontWeightType.regular,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ),
    );
  }

  /// Action Menu
  DataCell _buildActionsMenu(AllInvoiceEntity invoice, BuildContext parentContext) {
    return DataCell(
      PopupMenuButton(
        splashRadius: 20,
        tooltip: '',
        icon: const Icon(Icons.more_vert),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        clipBehavior: Clip.hardEdge,
        position: PopupMenuPosition.under,
        menuPadding: const EdgeInsets.all(4.0),
        shadowColor: AppColors.grey70,
        onSelected: (item) => controller.onSelected(item),
        itemBuilder: (context) => [
          PopupMenuItem(
            onTap: () async {
              await controller.printInvoice(invoice.invoiceId);
            },
            enabled: true,
            value: 0,
            child: Row(
              children: [
                const Icon(Icons.print, size: 20),
                gapW8,
                AppText.primary(
                  LocaleKeys.print_print.tr,
                  color: AppColors.todoTitle,
                  fontSize: 13.0,
                  fontWeight: FontWeightType.regular,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          PopupMenuItem(
            value: 1,
            onTap: () async {
              await controller.downloadInvoice(invoice.invoiceId);
            },
            child: Row(
              children: [
                const Icon(Icons.download, size: 20),
                gapW8,
                AppText.primary(
                  LocaleKeys.download_download.tr,
                  color: AppColors.todoTitle,
                  fontSize: 13.0,
                  fontWeight: FontWeightType.regular,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          PopupMenuItem(
            value: 2,
            onTap: () async {
              await showDialog(
                context: context,
                builder: (BuildContext context) {
                  return SendEmailDialog(
                    sendEmailParam: controller.sendEmailParam(invoice),
                    onAddEmails: (emails) {
                      controller.onAddEmail(emails);
                    },
                    onSendEmail: () {
                      controller.sendEmail(invoice, parentContext);
                    },
                  );
                },
              );
            },
            child: Row(
              children: [
                const Icon(Icons.email, size: 20),
                gapW8,
                AppText.primary(
                  'Email',
                  color: AppColors.todoTitle,
                  fontSize: 13.0,
                  fontWeight: FontWeightType.regular,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ///Bottom Buttons
  Widget get _buildPaginationControls {
    int totalPages = (controller.totalInvoices / controller.rowsPerPage.value).ceil();
    List<Widget> pageButtons = [];

    for (int i = 1; i <= totalPages; i++) {
      pageButtons.add(
        GestureDetector(
          onTap: () {
            controller.currentPage.value = i;
            controller.findAllInvoices();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            decoration: BoxDecoration(
              border: const Border(
                right: BorderSide(color: AppColors.grey90, width: 1.0),
              ),
              color: controller.currentPage.value == i ? AppColors.cyanShade30 : Colors.transparent,
            ),
            child: Text(
              '$i',
              style: TextStyle(
                color: controller.currentPage.value == i ? Colors.white : AppColors.green8DB,
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 32.0,
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.grey90,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(3.0),
          ),
          child: Row(
            children: [
              IconButton(
                padding: const EdgeInsets.only(left: 8),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.keyboard_double_arrow_left,
                  size: 16,
                  color: controller.currentPage.value > 1 ? AppColors.green8DB : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value > 1
                    ? () {
                        controller.currentPage.value = 1;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
              IconButton(
                padding: const EdgeInsets.only(left: 8, right: 5),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.chevron_left,
                  size: 16,
                  color: controller.currentPage.value > 1 ? AppColors.green8DB : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value > 1
                    ? () {
                        controller.currentPage.value--;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
              Row(children: pageButtons),
              IconButton(
                padding: const EdgeInsets.only(left: 5, right: 8),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: controller.currentPage.value < totalPages
                      ? AppColors.green8DB
                      : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value < totalPages
                    ? () {
                        controller.currentPage.value++;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
              IconButton(
                padding: const EdgeInsets.only(right: 8),
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.keyboard_double_arrow_right,
                  size: 16,
                  color: controller.currentPage.value < totalPages
                      ? AppColors.green8DB
                      : AppColors.grey70,
                ),
                splashRadius: 20,
                onPressed: controller.currentPage.value < totalPages
                    ? () {
                        controller.currentPage.value = totalPages;
                        controller.findAllInvoices();
                      }
                    : null,
              ),
            ],
          ),
        ),
        Container(
          height: 32.0,
          margin: const EdgeInsets.only(top: 12, bottom: 12, right: 12),
          padding: const EdgeInsets.only(left: 12.0, right: 8.0),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.grey90,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(3.0),
          ),
          child: DropdownButton<int>(
            focusColor: Colors.transparent,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.normal,
              fontFamily: FontFamilyType.openSan.name(),
            ),
            padding: EdgeInsets.zero,
            value: controller.rowsPerPage.value,
            underline: const SizedBox.shrink(),
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  height: 32.0,
                  width: 1.0,
                  color: AppColors.grey90, // Color of the line
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
            onChanged: (int? newValue) {
              controller.rowsPerPage.value = newValue!;
              controller.currentPage.value = 1; // Reset to first page
              controller.findAllInvoices();
            },
            items: [5, 10, 20, 50].map<DropdownMenuItem<int>>((int value) {
              return DropdownMenuItem<int>(
                value: value,
                child: Padding(
                  padding: EdgeInsets.zero,
                  child: AppText.primary(
                    '$value ${LocaleKeys.resultsPerPage_results_per_page.tr}',
                    color: AppColors.todoTitle,
                    fontSize: 13.0,
                    fontWeight: FontWeightType.regular,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
