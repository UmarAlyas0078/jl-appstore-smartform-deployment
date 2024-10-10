import 'dart:convert';
import 'dart:html' as html;

import 'package:direct_sale/app/utils/app_extensions.dart';
import 'package:direct_sale/app/utils/string_extension.dart';
import 'package:direct_sale/domain/entity/invoice_detail_entity.dart';
import 'package:direct_sale/domain/entity/nominal_code_entity.dart';
import 'package:direct_sale/domain/entity/update_nominal_code_entity.dart';
import 'package:direct_sale/domain/usecase/invoice_use_case/invocie_detail_use_case.dart';
import 'package:direct_sale/domain/usecase/print_invoice_use_case.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/invoice_detail/widgets/custom_dialog_delete_or_edit.dart';
import 'package:direct_sale/presentation/invoice_detail/widgets/nominal_code_dialog.dart';
import 'package:direct_sale/presentation/widgets/popup/date_popup.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:printing/printing.dart';

import '../../app/services/app_storage.dart';
import '../../app/utils/util.dart';
import '../../data/api/request/invoice_update_address_request.dart';
import '../../data/api/request/send_email_request.dart';
import '../../domain/entity/invoice_line_entity.dart';
import '../../domain/usecase/invoice_use_case/invoice_update_address_use_case.dart';
import '../../domain/usecase/invoice_use_case/invoice_update_use_case.dart';
import '../../domain/usecase/invoice_use_case/nominal_code_use_case.dart';
import '../../domain/usecase/invoice_use_case/update_nominal_code_use_case.dart';
import '../../domain/usecase/send_email_invoice_use_case.dart';
import '../home/custom_widget/send_email_dialog.dart';
import '../widgets/common/loading_indicator.dart';
import '../widgets/common/snack_bar.dart';

class InvoiceDetailController extends GetxController {
  InvoiceDetailController({
    required this.invoiceDetailUseCase,
    required this.invoiceUpdateAddressUseCase,
    required this.invoiceUpdateUseCase,
    required this.nominalCodeUseCase,
    required this.updateNominalCodeUseCase,
    required this.printInvoiceUseCase,
    required this.sendEmailInvoiceUseCase,
  });

  /// InvoiceDetailUseCase
  final InvoiceDetailUseCase invoiceDetailUseCase;
  final InvoiceUpdateAddressUseCase invoiceUpdateAddressUseCase;
  final InvoiceUpdateUseCase invoiceUpdateUseCase;
  final NominalCodeUseCase nominalCodeUseCase;
  final UpdateNominalCodeUseCase updateNominalCodeUseCase;
  final PrintInvoiceUseCase printInvoiceUseCase;

  /// Send email invoice
  final SendEmailInvoiceUseCase sendEmailInvoiceUseCase;

  /// Variables
  final _invoiceDateRaised = Rx<DateTime?>(DateTime.now());
  final isChanged = RxBool(false);
  var selectedAddress = Rxn<String?>();
  var selectedName = Rxn<String?>();
  var invoiceId = Rxn<String?>();
  String customerOrderNumberTextEditingControllerText = '';
  String invoiceHeaderTextEditingControllerText = '';
  String accountNumberTextEditingControllerText = '';
  String notesTextEditingControllerText = '';
  String termsTextEditingControllerText = '';
  var invoiceEntity = Rxn<InvoiceDetailEntity>();
  var updatedInvoiceEntity = Rxn<InvoiceDetailEntity>();
  var selectedInvoiceLine = Rxn<InvoiceLineEntity>();
  var invoiceLineEntity = RxList<InvoiceLineEntity>();
  var invoiceDateRaisedErrorText = RxnString();

  var listNominalCodeEntity = RxList<NominalCodeEntity>();
  OverlayEntry? nominalCodeOverlayEntry;
  var selectedNominalCode = Rxn<NominalCodeEntity>();
  bool isNominalCodeDropdownOpen = false;

  var emailList = RxList<String>([]);

  /// Global key for pop up
  final GlobalKey buttonKey = GlobalKey();

  /// Controller's
  final TextEditingController invoiceDateRaisedTextEditingController = TextEditingController();
  final TextEditingController customerOrderNumberTextEditingController = TextEditingController();
  final TextEditingController invoiceHeaderTextEditingController = TextEditingController();
  final TextEditingController accountNumberTextEditingController = TextEditingController();
  final TextEditingController termsTextEditingController = TextEditingController();
  final TextEditingController notesTextEditingController = TextEditingController();

  /// for popup
  final TextEditingController nameTextEditingController = TextEditingController();
  final TextEditingController addressTextEditingController = TextEditingController();
  final TextEditingController areaTextEditingController = TextEditingController();
  final TextEditingController cityTextEditingController = TextEditingController();
  final TextEditingController countyStateTextEditingController = TextEditingController();
  final TextEditingController zipCodeTextEditingController = TextEditingController();

  final ScrollController scrollController = ScrollController();
  final ScrollController dataTableScrollController = ScrollController();

  /// Setters and Getters for variables and controllers values and validations methods
  set invoiceDateRaised(DateTime? value) {
    if (value != null) {
      bool isSameDate = _invoiceDateRaised.value?.isSameDate(value) ?? false;
      if (!isSameDate) {
        isChanged.value = true;
      }
      invoiceDateRaisedTextEditingController.text = value.toDateString(format: 'dd/MM/yyyy');
    } else {
      invoiceDateRaisedTextEditingController.text = '';
    }
    _invoiceDateRaised.value = value;
  }

  /// Show Date Raised Popup
  Future<void> showInvoiceRaisedDate() async {
    Get.generalDialog(
      pageBuilder: (_, __, ___) {
        return DatePopup(
          selectedDate: _invoiceDateRaised.value ?? DateTime.now(),
          maximumDate: DateTime.now().add(const Duration(days: 1825)),
          onActiveActionPressed: (DateTime selectedDate) {
            clearError();
            invoiceDateRaised = selectedDate;
          },
          onPassiveActionPressed: () {},
          width: Get.width * 0.5,
        );
      },
      transitionDuration: const Duration(milliseconds: 10),
    );
  }

  /// Clear Error Text from all fields
  Future<void> clearError() async {
    invoiceDateRaisedErrorText.value = null;
  }

  void clearSelectedDate() {
    invoiceDateRaisedTextEditingController.text = '';
    invoiceDateRaisedErrorText.value = LocaleKeys.txtRaisedDateRequired_txt_raised_date_required.tr;
  }

  /// Validate the form
  Future<bool> validateForm() async {
    bool isFormValid = true;
    if (invoiceDateRaisedTextEditingController.text.isEmpty) {
      invoiceDateRaisedErrorText.value =
          LocaleKeys.txtRaisedDateRequired_txt_raised_date_required.tr;
      isFormValid = false;
    }
    return isFormValid;
  }

  /// On Saved the form data
  Future<void> onSaved(BuildContext context) async {
    await clearError();
    if (await validateForm()) {
      updatedInvoiceEntity.value = invoiceEntity.value?.copyWith(
        accountNumber: accountNumberTextEditingController.text,
        customerOrderNumber: customerOrderNumberTextEditingController.text,
        invoiceHeader: invoiceHeaderTextEditingController.text,
        dateRaised: invoiceDateRaisedTextEditingController.text.toServerDateTime(),
        terms: termsTextEditingController.text,
        notes: notesTextEditingController.text,
      );
      await invoiceUpdate(updatedInvoiceEntity.value, context);
    }
  }

  /// On Saved the form data
  Future<void> onRevertChanges() async {
    isChanged.value = false;
    customerOrderNumberTextEditingController.text = customerOrderNumberTextEditingControllerText;
    invoiceHeaderTextEditingController.text = invoiceHeaderTextEditingControllerText;
    accountNumberTextEditingController.text = accountNumberTextEditingControllerText;
    termsTextEditingController.text = termsTextEditingControllerText;
    notesTextEditingController.text = notesTextEditingControllerText;
  }

  Future<void> getInvoiceDetails({bool showLoading = true}) async {
    if (showLoading) {
      showLoadingIndicator();
    }

    try {
      final result = await invoiceDetailUseCase.execute(
        InvoiceDetailUseCaseParams(
          searchItem: invoiceId.value ?? '',
        ),
      );

      _updateInvoiceData(result);
    } catch (error) {
      showSnackBar(description: error.toString());
    } finally {
      hideLoadingIndicator();
    }
  }

  /// update the invoice data
  void _updateInvoiceData(InvoiceDetailEntity result) {
    invoiceEntity.value = result;
    invoiceLineEntity.value = result.invoiceLines ?? <InvoiceLineEntity>[];

    // update date fields
    _updateDateFields(result);

    // update text controllers
    _updateTextControllers(result);

    // cache text values for editing (if applicable)
    _cacheTextControllerValues(result);
  }

  /// update date fields
  void _updateDateFields(InvoiceDetailEntity result) {
    invoiceDateRaisedTextEditingController.text =
        result.dateRaised?.toStrFromServerDateTime().toDateString(format: "dd/MM/yyyy") ??
            'dd/MM/yyyy';
    _invoiceDateRaised.value = result.dateRaised?.toStrFromServerDateTime();
  }

  /// update TextEditingControllers
  void _updateTextControllers(InvoiceDetailEntity result) {
    customerOrderNumberTextEditingController.text = result.customerOrderNumber ?? '';
    invoiceHeaderTextEditingController.text = result.invoiceHeader ?? '';
    accountNumberTextEditingController.text = result.accountNumber ?? '';
    termsTextEditingController.text = result.terms ?? '';
    notesTextEditingController.text = result.notes ?? '';
  }

  /// cache text values for editing purposes
  void _cacheTextControllerValues(InvoiceDetailEntity result) {
    customerOrderNumberTextEditingControllerText = result.customerOrderNumber ?? '';
    invoiceHeaderTextEditingControllerText = result.invoiceHeader ?? '';
    accountNumberTextEditingControllerText = result.accountNumber ?? '';
    termsTextEditingControllerText = result.terms ?? '';
    notesTextEditingControllerText = result.notes ?? '';
  }

  Future<void> getNominalCodes() async {
    try {
      final result = await nominalCodeUseCase.execute();
      listNominalCodeEntity.value = result ?? <NominalCodeEntity>[];
    } catch (error) {
      showSnackBar(description: error.toString());
    }
  }

  Future<void> invoiceUpdateAddress() async {
    showLoadingIndicator();
    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        final result = await invoiceUpdateAddressUseCase.execute(
          InvoiceUpdateAddressUseCaseParams(
            request: InvoiceUpdateAddressRequest(
              address1: addressTextEditingController.text,
              address2: areaTextEditingController.text,
              address3: cityTextEditingController.text,
              address4: countyStateTextEditingController.text,
              postcode: zipCodeTextEditingController.text,
              addressName: nameTextEditingController.text,
              invoiceId: invoiceEntity.value?.invoiceId ?? '',
            ),
          ),
        );
        if (result != null) {
          getInvoiceDetails(showLoading: false);
        }
      } on String catch (error) {
        hideLoadingIndicator();
        showSnackBar(description: error);
      }
    });
  }

  Future<void> invoiceUpdate(InvoiceDetailEntity? entity, BuildContext context) async {
    showLoadingIndicator();
    try {
      final result = await invoiceUpdateUseCase.execute(
        InvoiceUpdateUseCaseParams(
          request: entity ?? InvoiceDetailEntity(),
        ),
      );
      if (result != null) {
        isChanged.value = false;
        Util.showSuccessToast(
          message:
              '${LocaleKeys.txtInvoice_txt_invoice.tr} ${result.invoiceNumber} ${LocaleKeys.txtSuccessMessage_txt_success_message.tr}',
          context: context,
        );
        hideLoadingIndicator();
      }
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Check if the new text is different from the current text
  void checkForChanges() {
    isChanged.value = customerOrderNumberTextEditingController.text !=
            customerOrderNumberTextEditingControllerText ||
        invoiceHeaderTextEditingController.text != invoiceHeaderTextEditingControllerText ||
        accountNumberTextEditingController.text != accountNumberTextEditingControllerText ||
        notesTextEditingController.text != notesTextEditingControllerText ||
        termsTextEditingController.text != termsTextEditingControllerText;
  }

  /// Show Custom Dialog (Delete or Edit)
  Future<void> showInvoiceAddressDialog(
      {bool isDeleteOrEdit = false, required Function(bool?) onDeleted}) async {
    _populateAddressControllers();
    await Get.dialog(
      CustomDialogDeleteOrEdit(
        title: isDeleteOrEdit
            ? LocaleKeys.txtConfirmDelete_txt_confirm_delete
            : LocaleKeys.txtSelectInvoiceAddress_txt_select_invoice_address,
        content: LocaleKeys.txtProceed_txt_proceed,
        onConfirm: (selectedValue) {
          if (isDeleteOrEdit) {
            onDeleted(true);
            Get.back();
          } else {
            Get.back();
            updateInvoiceAddress(selectedValue);
          }
        },
        onCancel: () {
          Get.back(); // Close the dialog
        },
        customerName: invoiceEntity.value?.customerName ?? '',
        customerAddress: invoiceEntity.value?.customerAddress?.cleanText() ?? '',
        siteName: invoiceEntity.value?.siteName ?? '',
        siteAddress: invoiceEntity.value?.siteAddress?.cleanText() ?? '',
        nameTextEditingController: nameTextEditingController,
        addressTextEditingController: addressTextEditingController,
        areaTextEditingController: areaTextEditingController,
        cityTextEditingController: cityTextEditingController,
        countyStateTextEditingController: countyStateTextEditingController,
        zipCodeTextEditingController: zipCodeTextEditingController,
        isDeleteOrEdit: isDeleteOrEdit,
      ),
      barrierDismissible: false, // Prevent closing by tapping outside
    );
  }

  void _populateAddressControllers() {
    nameTextEditingController.text = invoiceEntity.value?.addressName ?? '';
    addressTextEditingController.text = invoiceEntity.value?.address1 ?? '';
    areaTextEditingController.text = invoiceEntity.value?.address2 ?? '';
    cityTextEditingController.text = invoiceEntity.value?.address3 ?? '';
    countyStateTextEditingController.text = invoiceEntity.value?.address4 ?? '';
    zipCodeTextEditingController.text = invoiceEntity.value?.postcode ?? '';
  }

  /// Show Custom Dialog (Delete or Edit)
  void showNominalCodeDialog() {
    Get.dialog(
      LayoutBuilder(
        builder: (context, constraints) {
          hideNominalCodeOverlay();
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              hideNominalCodeOverlay();
            },
            child: const NominalCodeDialog(),
          );
        },
      ),
      barrierDismissible: false, // Prevent closing by tapping outside
    );
  }

  /// Update selected address
  Future<void> updateInvoiceAddress(String selectedValue) async {
    if (selectedValue == 'Customer') {
      _setInvoiceAddress(
        address: invoiceEntity.value?.customerAddress,
        name: invoiceEntity.value?.customerName,
        address1: invoiceEntity.value?.customerAddress1,
        address2: invoiceEntity.value?.customerAddress2,
        address3: invoiceEntity.value?.customerAddress3,
        address4: invoiceEntity.value?.customerAddress4,
        postcode: invoiceEntity.value?.customerPostcode,
      );
    } else if (selectedValue == 'Site') {
      _setInvoiceAddress(
        address: invoiceEntity.value?.siteAddress,
        name: invoiceEntity.value?.siteName,
        address1: invoiceEntity.value?.siteAddress1,
        address2: invoiceEntity.value?.siteAddress2,
        address3: invoiceEntity.value?.siteAddress3,
        address4: invoiceEntity.value?.siteAddress4,
        postcode: invoiceEntity.value?.sitePostcode,
      );
    } else {
      _setCustomAddress();
    }
    await invoiceUpdateAddress();
  }

  void _setInvoiceAddress({
    required String? address,
    required String? name,
    required String? address1,
    required String? address2,
    required String? address3,
    required String? address4,
    required String? postcode,
  }) {
    selectedAddress.value = address ?? 'N/A';
    selectedName.value = name ?? 'N/A';

    addressTextEditingController.text = address1 ?? '';
    areaTextEditingController.text = address2 ?? '';
    cityTextEditingController.text = address3 ?? '';
    countyStateTextEditingController.text = address4 ?? '';
    zipCodeTextEditingController.text = postcode ?? '';
    nameTextEditingController.text = name ?? '';
  }

  void _setCustomAddress() {
    selectedAddress.value = [
      addressTextEditingController.text,
      areaTextEditingController.text,
      cityTextEditingController.text,
      countyStateTextEditingController.text,
      zipCodeTextEditingController.text,
    ].where((element) => element.isNotEmpty).join(', ');

    selectedName.value = nameTextEditingController.text;
  }

  Future<void> onUpdateNominalCode() async {
    showLoadingIndicator();
    Future.delayed(const Duration(milliseconds: 100), () async {
      try {
        final result = await updateNominalCodeUseCase.execute(
          UpdateNominalCodeUseCaseParams(
            entity: UpdateNominalCodeEntity(
              invoiceGuid: invoiceEntity.value?.invoiceId ?? '',
              nominalCodeId: selectedNominalCode.value?.id ?? '',
              nominalCode: selectedNominalCode.value?.code ?? '',
              nominalCodeDescription: selectedNominalCode.value?.description ?? '',
            ),
            invoiceLineId: selectedInvoiceLine.value?.invoiceLineId ?? '',
          ),
        );
        if (result != null) {
          getInvoiceDetails(showLoading: false);
        }
      } on String catch (error) {
        hideLoadingIndicator();
        showSnackBar(description: error);
      }
    });
    // we will use the end point for update nominal code after api is ready
  }

  /// Hide Nominal Code Overlay
  void hideNominalCodeOverlay() {
    if (isNominalCodeDropdownOpen && nominalCodeOverlayEntry != null) {
      nominalCodeOverlayEntry?.remove();
      nominalCodeOverlayEntry = null;
      isNominalCodeDropdownOpen = false;
    }
  }

  void onInvoiceLineDescriptionTap(InvoiceLineEntity item) {
    selectedInvoiceLine.value = item;
    showNominalCodeDialog();
  }

  Future<void> loadInvoiceData(String? id) async {
    invoiceId.value = id;
    clearError();
    isChanged.value = false;
    await getInvoiceDetails();
    await getNominalCodes();
  }

  void onAddEmail(List<String> emails) {
    emailList.assignAll(emails);
  }

  SendEmailParam get sendEmailParam => SendEmailParam(
        invoiceId: invoiceEntity.value?.invoiceId,
        totalExcludeVAT: invoiceEntity.value?.getTotalIncludingVAT(),
        invoiceNumber: invoiceEntity.value?.invoiceNumber,
        customerName: invoiceEntity.value?.customerName,
        dateRaised: invoiceEntity.value?.dateRaised?.toStrFromServerDateTime(),
        companyName: AppStorage.instance.clientName,
        contactEmail: AppStorage.instance.email,
        sender: AppStorage.instance.userName,
      );

  /// Send email
  Future<void> sendEmail(BuildContext context) async {
    final String recipient = emailList.join(', ');
    String subject = 'Invoice from ${sendEmailParam.companyName ?? ''}';
    String body =
        "Dear ${sendEmailParam.customerName ?? ''},<br><br>Please find your invoice attached for the recent Direct Sale on ${sendEmailParam.dateRaised?.toPdfDate()}.<br>Invoice Number: ${sendEmailParam.invoiceNumber}<br>Total Amount: ${sendEmailParam.totalExcludeVAT} £<br>If you have any questions, feel free to contact us at ${sendEmailParam.contactEmail}.<br><br>Thank you for your business.<br>Best regards,<br><br>${sendEmailParam.sender ?? ''}<br>${sendEmailParam.companyName ?? ''}";

    try {
      SendEmailRequest request = SendEmailRequest(
        recipient: recipient,
        subject: subject,
        body: body,
      );
      showLoadingIndicator();
      final result = await sendEmailInvoiceUseCase.execute(
        {'invoiceId': invoiceEntity.value?.invoiceId, 'param': request},
      );
      if (result) {
        hideLoadingIndicator();
        Future.delayed(const Duration(milliseconds: 200), () async {
          Util.showSuccessToast(message: 'Email sent successfully', context: context);
        });
      }
      hideLoadingIndicator();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Print pdf
  Future<void> printInvoice() async {
    try {
      showLoadingIndicator();
      final result = await printInvoiceUseCase.execute(invoiceEntity.value?.invoiceId ?? '');
      await Printing.layoutPdf(
        onLayout: (_) async => result.bytes,
      );
      hideLoadingIndicator();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  /// Download invoice
  Future<void> downloadInvoice() async {
    try {
      showLoadingIndicator();
      final result = await printInvoiceUseCase.execute(invoiceEntity.value?.invoiceId ?? '');
      final base64Pdf = base64Encode(result.bytes);
      final url = 'data:application/pdf;base64,$base64Pdf';

      html.AnchorElement(href: url)
        ..setAttribute('download', 'document.pdf')
        ..setAttribute('target', '_blank')
        ..click();
      hideLoadingIndicator();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  void _disposeControllers() {
    invoiceDateRaisedTextEditingController.dispose();
    customerOrderNumberTextEditingController.dispose();
    invoiceHeaderTextEditingController.dispose();
    accountNumberTextEditingController.dispose();
    termsTextEditingController.dispose();
    nameTextEditingController.dispose();
    addressTextEditingController.dispose();
    areaTextEditingController.dispose();
    cityTextEditingController.dispose();
    countyStateTextEditingController.dispose();
    zipCodeTextEditingController.dispose();
    notesTextEditingController.dispose();
    scrollController.dispose();
  }

  @override
  void onInit() {
    super.onInit();
    _invoiceDateRaised.value = DateTime.now();
    invoiceDateRaisedTextEditingController.text =
        _invoiceDateRaised.value!.toDateString(format: 'dd/MM/yyyy');
    customerOrderNumberTextEditingController.text = customerOrderNumberTextEditingControllerText;
    invoiceHeaderTextEditingController.text = invoiceHeaderTextEditingControllerText;
    accountNumberTextEditingController.text = accountNumberTextEditingControllerText;
    termsTextEditingController.text = termsTextEditingControllerText;
  }

  @override
  void onClose() {
    _disposeControllers();
    super.dispose();
  }
}

/// Account Number Formatter
class AccountNumberFormatter extends TextInputFormatter {
  final int maxLength;
  final bool withSpaces;

  AccountNumberFormatter({this.withSpaces = true, this.maxLength = 255});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text.replaceAll(' ', '');

    // Ensure the input doesn't exceed the maximum allowed length
    if (text.length > maxLength) {
      return oldValue; // Reject the new input if it exceeds the limit
    }

    if (!withSpaces) {
      // For customer order number, just return the digits as is
      return TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }

    final newText = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i % 4 == 0 && i != 0) {
        newText.write(' ');
      }
      newText.write(text[i]);
    }

    return TextEditingValue(
      text: newText.toString(),
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
