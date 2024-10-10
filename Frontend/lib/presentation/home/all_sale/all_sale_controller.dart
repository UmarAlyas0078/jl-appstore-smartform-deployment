import 'dart:convert';
import 'dart:html' as html;

import 'package:direct_sale/app/config/app_constant.dart';
import 'package:direct_sale/app/config/app_enum.dart';
import 'package:direct_sale/app/utils/app_extensions.dart';
import 'package:direct_sale/data/api/request/find_all_invoices_request.dart';
import 'package:direct_sale/data/api/request/send_email_request.dart';
import 'package:direct_sale/di/config_module.dart';
import 'package:direct_sale/domain/entity/all_invoice_entity.dart';
import 'package:direct_sale/domain/usecase/export_invoice_cvs_use_case.dart';
import 'package:direct_sale/domain/usecase/find_all_invoice_use_case.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/custom_widget/send_email_dialog.dart';
import 'package:direct_sale/presentation/widgets/indicator/loading_indicator_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:printing/printing.dart';

import '../../../app/services/app_storage.dart';
import '../../../app/utils/util.dart';
import '../../../domain/usecase/delete_invoice_use_case.dart';
import '../../../domain/usecase/print_invoice_use_case.dart';
import '../../../domain/usecase/send_email_invoice_use_case.dart';
import '../../widgets/common/snack_bar.dart';
import 'invoice_columns.dart';

class AllSaleController extends GetxController with ConfigModule {
  AllSaleController({
    required this.findAllInvoiceUseCase,
    required this.printInvoiceUseCase,
    required this.exportInvoiceCsvUseCase,
    required this.deleteInvoiceUseCase,
    required this.sendEmailInvoiceUseCase,
  });

  /// FindAllInvoiceUseCase
  final FindAllInvoiceUseCase findAllInvoiceUseCase;

  /// Print and download invoice
  final PrintInvoiceUseCase printInvoiceUseCase;

  /// Export invoice to csv
  final ExportInvoiceCsvUseCase exportInvoiceCsvUseCase;

  /// Delete invoice
  final DeleteInvoiceUseCase deleteInvoiceUseCase;

  /// Send email invoice
  final SendEmailInvoiceUseCase sendEmailInvoiceUseCase;

  /// List of AllInvoiceEntity
  var allInvoiceEntities = RxList<AllInvoiceEntity>();

  /// Controller's
  final fromDateController = TextEditingController();
  final toDateController = TextEditingController();
  final searchController = TextEditingController();
  final scrollController = ScrollController();

  var currentPage = PageConstants.defaultPageNumber.obs;
  var rowsPerPage = PageConstants.defaultPageSize.obs;
  var emailList = RxList<String>([]);

  var totalInvoices = RxInt(0);

  /// Filter
  final Rx<Filter> selectedFilter = Rx<Filter>(Filter.lastThirtyDay);
  Filter copySelectedFilter = Filter.lastThirtyDay;

  final filterKey = GlobalKey();

  final filters = {
    Filter.lastThirtyDay: LocaleKeys.last30days_last_30_days.tr,
    Filter.lastThreeMonth: LocaleKeys.last3months_last_3_months.tr,
    Filter.lastSixMonth: LocaleKeys.last6months_last_6_months.tr,
    Filter.lastTwelveMonth: LocaleKeys.last12months_last_12_months.tr,
    Filter.custom: LocaleKeys.customRange_custom_range.tr
  };

  /// Columns Header
  late List<InvoiceColumn> _originalColumnsVisibility;
  var columnsVisibility = <InvoiceColumn>[
    InvoiceColumn(
      name: LocaleKeys.invoiceNumber_invoice_number,
      key: ConstantsAllSaleColumnKey.invoiceNumber,
      isChecked: true,
    ),
    InvoiceColumn(
      name: LocaleKeys.customerName_customer_name,
      key: ConstantsAllSaleColumnKey.customerName,
      isChecked: true,
    ),
    InvoiceColumn(
      name: LocaleKeys.siteName_site_name,
      key: ConstantsAllSaleColumnKey.siteName,
      isChecked: true,
    ),
    InvoiceColumn(
      name: LocaleKeys.invoiceTo_invoice_to,
      key: ConstantsAllSaleColumnKey.invoiceTo,
      isChecked: true,
    ),
    InvoiceColumn(
      name: LocaleKeys.dateRaised_date_raised,
      key: ConstantsAllSaleColumnKey.dateRaised,
      isChecked: true,
    ),
    InvoiceColumn(
      name: LocaleKeys.amount_amount,
      key: ConstantsAllSaleColumnKey.vatAmount,
      isChecked: true,
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    _originalColumnsVisibility = List.from(columnsVisibility);
    findAllInvoices();
  }

  SendEmailParam sendEmailParam(AllInvoiceEntity invoice) {
    return SendEmailParam(
      invoiceId: invoice.invoiceId,
      totalExcludeVAT: invoice.getTotalIncludingVAT(),
      invoiceNumber: invoice.invoiceNumber ?? '',
      customerName: invoice.customerName ?? '',
      dateRaised: invoice.dateRaised,
      companyName: AppStorage.instance.clientName,
      contactEmail: AppStorage.instance.email,
      sender: AppStorage.instance.userName,
    );
  }

  void onAddEmail(List<String> emails) {
    emailList.assignAll(emails);
  }

  void resetColumns() {
    columnsVisibility.assignAll(List.from(_originalColumnsVisibility));
    for (var column in columnsVisibility) {
      column.isChecked.value = true;
    }
  }

  void resetDateFields() {
    if (selectedFilter.value == Filter.custom) {
      fromDateController.clear();
      toDateController.clear();
    }
  }

  void onSelected(int item) {
    switch (item) {
      case 0:
        // Handle print action
        break;
      case 1:
        // Handle download action
        break;
    }
  }

  /// Fetch All Invoices
  Future<void> findAllInvoices() async {
    _showLoadingIndicator();
    // Reset Invoices
    totalInvoices.value = 0;
    allInvoiceEntities.value = [];

    // Get Invoices based on the selected filter
    final dates = _getFilterDates;
    String startDate = dates['startDate']!;
    String endDate = dates['endDate']!;

    // Fetch invoices with dynamic date range
    final result = await findAllInvoiceUseCase.execute(
      FindAllInvoicesRequest(
        pageNumber: currentPage.value,
        pageSize: rowsPerPage.value,
        startDate: startDate,
        endDate: endDate,
        searchTerm: searchController.text,
      ),
    );
    totalInvoices.value = result.totalInvoices;
    allInvoiceEntities.value = result.allInvoiceEntity;
    _hideLoadingIndicator();
  }

  Map<String, String> get _getFilterDates {
    // Variables to hold the date range
    DateTime dateNow = DateTime.now();
    String startDateString;
    String endDateString = dateNow.toDateString(); // End date is usually today

    // Get Invoices based on the selected filter
    switch (selectedFilter.value) {
      case Filter.lastThirtyDay:
        startDateString = dateNow.subtract(const Duration(days: 30)).toDateString();
        break;
      case Filter.lastThreeMonth:
        startDateString = dateNow.subtractMonths(3).toDateString();
        break;
      case Filter.lastSixMonth:
        startDateString = dateNow.subtractMonths(6).toDateString();
        break;
      case Filter.lastTwelveMonth:
        startDateString = dateNow.subtractMonths(12).toDateString();
        break;
      case Filter.custom:
        startDateString = fromDateController.text;
        endDateString = toDateController.text;
        break;
      default:
        startDateString = dateNow.subtract(const Duration(days: 30)).toDateString();
        break;
    }

    // Return both the start and end date
    return {
      'startDate': startDateString,
      'endDate': endDateString,
    };
  }

  /// Send email
  Future<void> sendEmail(AllInvoiceEntity invoiceEntity, BuildContext context) async {
    final sender = sendEmailParam(invoiceEntity);
    final String recipient = emailList.join(', ');
    String subject = 'Invoice from ${sender.companyName ?? ''}';
    String body =
        "Dear ${sender.customerName ?? ''},<br><br>Please find your invoice attached for the recent Direct Sale on ${sender.dateRaised?.toPdfDate()}.<br>Invoice Number: ${sender.invoiceNumber}<br>Total Amount: ${sender.totalExcludeVAT} £<br>If you have any questions, feel free to contact us at ${sender.contactEmail}.<br><br>Thank you for your business.<br>Best regards,<br><br>${sender.sender ?? ''}<br>${sender.companyName ?? ''}";

    try {
      SendEmailRequest request = SendEmailRequest(
        recipient: recipient,
        subject: subject,
        body: body,
      );
      _showLoadingIndicator();
      final result = await sendEmailInvoiceUseCase.execute(
        {'invoiceId': sender.invoiceId, 'param': request},
      );
      if (result) {
        _hideLoadingIndicator();
        Future.delayed(const Duration(milliseconds: 200), () async {
          Util.showSuccessToast(message: 'Email sent successfully', context: context);
        });
      }
      _hideLoadingIndicator();
    } on String catch (error) {
      _hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Delete invoice
  Future<void> deleteInvoice(String invoiceId) async {
    try {
      _showLoadingIndicator();
      final result = await deleteInvoiceUseCase.execute(invoiceId);
      if (result) {
        _hideLoadingIndicator();
        await findAllInvoices();
      }
      _hideLoadingIndicator();
    } on String catch (error) {
      _hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Print pdf
  Future<void> exportInvoiceCsv() async {
    try {
      // Get Invoices based on the selected filter
      final dates = _getFilterDates;
      String startDate = dates['startDate']!;
      String endDate = dates['endDate']!;
      final request = FindAllInvoicesRequest(
        pageNumber: currentPage.value,
        pageSize: rowsPerPage.value,
        startDate: startDate,
        endDate: endDate,
        searchTerm: searchController.text,
      );
      _showLoadingIndicator();
      final result = await exportInvoiceCsvUseCase.execute(request);
      final base64Cvs = base64Encode(result.bytes);
      final url = 'data:text/csv;base64,$base64Cvs';
      final fileName = DateTime.now().toFileName();
      html.AnchorElement(href: url)
        ..setAttribute('download', 'JLInvoiceExport_$fileName.csv')
        ..setAttribute('target', '_blank')
        ..click();
      _hideLoadingIndicator();
    } on String catch (error) {
      _hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Print pdf
  Future<void> printInvoice(String? invoiceId) async {
    try {
      _showLoadingIndicator();
      final result = await printInvoiceUseCase.execute(invoiceId ?? '');
      await Printing.layoutPdf(
        onLayout: (_) async => result.bytes,
      );
      _hideLoadingIndicator();
    } on String catch (error) {
      _hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Download invoice
  Future<void> downloadInvoice(String? invoiceId) async {
    try {
      _showLoadingIndicator();
      final result = await printInvoiceUseCase.execute(invoiceId ?? '');
      final base64Pdf = base64Encode(result.bytes);
      final url = 'data:application/pdf;base64,$base64Pdf';

      html.AnchorElement(href: url)
        ..setAttribute('download', 'document.pdf')
        ..setAttribute('target', '_blank')
        ..click();
      _hideLoadingIndicator();
    } on String catch (error) {
      _hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Show loading indicator
  void _showLoadingIndicator() {
    Future.delayed(const Duration(milliseconds: 100), () async {
      Get.generalDialog(
        pageBuilder: (_, __, ___) {
          return const LoadingIndicatorWidget();
        },
        transitionDuration: const Duration(),
      );
    });
  }

  /// Hide loading indicator
  void _hideLoadingIndicator() {
    Get.back();
  }

  /// Search Invoices
  Future<void> onSubmitSearch({required String searchTerm}) async {
    /// Reset page
    currentPage.value = 1;

    /// Clear search term if search with empty value
    if (searchTerm.isEmpty) {
      clearSearchTerm();
    }
    findAllInvoices();
  }

  void clearSearchTerm() {
    searchController.clear();
  }

  @override
  void onClose() {
    fromDateController.dispose();
    toDateController.dispose();
    super.onClose();
  }
}
