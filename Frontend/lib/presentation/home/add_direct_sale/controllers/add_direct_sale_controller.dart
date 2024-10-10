import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/config/app_constant.dart';
import 'package:direct_sale/app/utils/country_code_picker/country.dart';
import 'package:direct_sale/domain/entity/create_site_entity.dart';
import 'package:direct_sale/domain/entity/customer_tags_entity.dart';
import 'package:direct_sale/domain/entity/customer_type_entity.dart';
import 'package:direct_sale/data/api/request/search_site_request.dart';
import 'package:direct_sale/domain/entity/search_place_entity.dart';
import 'package:direct_sale/domain/usecase/invoice_use_case/nominal_code_use_case.dart';
import 'package:direct_sale/presentation/widgets/common/snack_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/config/app_config.dart';
import '../../../../app/services/app_storage.dart';
import '../../../../app/utils/util.dart';
import '../../../../data/api/request/create_invoice_lines.dart';
import '../../../../data/api/request/create_invoice_request.dart';
import '../../../../data/api/request/search_place_request.dart';
import '../../../../domain/entity/address_entity.dart';
import '../../../../domain/entity/customer_entity.dart';
import '../../../../domain/entity/error_entity.dart';
import '../../../../domain/entity/part_entity.dart';
import '../../../../domain/entity/part_library_entity.dart';
import '../../../../domain/entity/place_detail_entity.dart';
import '../../../../domain/entity/site_entity.dart';
import '../../../../domain/entity/tax_rate_entity.dart';
import '../../../../domain/usecase/account_manager_use_case.dart';
import '../../../../domain/usecase/create_customer_use_case.dart';
import '../../../../domain/usecase/address/get_place_detail_use_case.dart';
import '../../../../domain/usecase/address/make_address_suggestion_use_case.dart';
import '../../../../domain/usecase/create_invoice_use_case.dart';
import '../../../../domain/usecase/create_site_use_case.dart';
import '../../../../domain/usecase/customer_tags_use_case.dart';
import '../../../../domain/usecase/customer_types_use_case.dart';
import '../../../../domain/usecase/fetch_customers_use_case.dart';
import '../../../../domain/usecase/fetch_part_library_use_case.dart';
import '../../../../domain/usecase/fetch_parts_use_case.dart';
import '../../../../domain/usecase/fetch_sites_use_case.dart';
import '../../../../domain/usecase/fetch_tax_rate_use_case.dart';
import '../../../../domain/usecase/selling_rates_use_case.dart';
import '../../../../domain/usecase/site_areas_use_case.dart';
import '../../../../domain/usecase/site_tags_use_case.dart';
import '../../../../generated/locales.g.dart';
import '../../../widgets/common/loading_indicator.dart';
import '../model/drop_down_item.dart';
import '../model/part.dart';
import '../ui/add_customer/add_customer_dialog.dart';
import '../ui/add_site/add_site_dialog.dart';
import '../widget/overlay_manager.dart';

class AddDirectSaleController extends GetxController {
  AddDirectSaleController({
    required this.fetchPartLibraryUseCase,
    required this.fetchPartsUseCase,
    required this.fetchTaxRateUseCase,
    required this.createInvoiceUseCase,
    required this.fetchSitesUseCase,
    required this.fetchCustomersUseCase,
    required this.getNominalCodeUseCase,
    required this.customerTypesUseCase,
    required this.sellingRatesUseCase,
    required this.accountManagerUseCase,
    required this.siteAreasUseCase,
    required this.customerTagsUseCase,
    required this.createSiteUseCase,
    required this.createCustomerUseCase,
    required this.makeAddressSuggestionUseCase,
    required this.getPlaceDetailUseCase,
    required this.siteTagsUseCase,
  });

  final FetchCustomersUseCase fetchCustomersUseCase;
  final FetchSitesUseCase fetchSitesUseCase;
  final FetchPartLibraryUseCase fetchPartLibraryUseCase;
  final FetchPartsUseCase fetchPartsUseCase;
  final FetchTaxRateUseCase fetchTaxRateUseCase;
  final CreateInvoiceUseCase createInvoiceUseCase;
  final NominalCodeUseCase getNominalCodeUseCase;
  final CustomerTypesUseCase customerTypesUseCase;
  final SellingRatesUseCase sellingRatesUseCase;
  final AccountManagerUseCase accountManagerUseCase;
  final SiteAreasUseCase siteAreasUseCase;
  final CustomerTagsUseCase customerTagsUseCase;
  final CreateSiteUseCase createSiteUseCase;
  final CreateCustomerUseCase createCustomerUseCase;
  final SiteTagsUseCase siteTagsUseCase;

  /// Get suggestion use case
  MakeAddressSuggestionUseCase makeAddressSuggestionUseCase;

  /// Get place detail use case
  GetPlaceDetailUseCase getPlaceDetailUseCase;

  // Customer Form
  final TextEditingController customerOptionTextEditingController =
      TextEditingController();
  final TextEditingController siteOptionTextEditingController =
      TextEditingController();
  final TextEditingController invoiceToTextEditingController =
      TextEditingController();
  final TextEditingController accountNumberTextEditingController =
      TextEditingController();
  final TextEditingController deliveryLocationTextEditingController =
      TextEditingController();
  final TextEditingController descriptionTextEditingController =
      TextEditingController();

  String get invoiceTo => invoiceToTextEditingController.text;

  String get accountNumber => accountNumberTextEditingController.text;

  String get deliveryLocation => deliveryLocationTextEditingController.text;

  String get customerSelectOptionText =>
      customerOptionTextEditingController.text;

  String get siteSelectOptionText => siteOptionTextEditingController.text;
  String selectedOption = LocaleKeys.addDirectSale_existing_customer.tr;

  var isLoadingCustomer = false.obs;
  var isLoadingSite = false.obs;
  var isLoadingAddPart = false.obs;
  var isLoadingEditPart = false.obs;
  var isLoadingAddLibrary = false.obs;
  var isLoadingEditLibrary = false.obs;
  var isLoadingAddTaxRate = false.obs;
  var isLoadingEditTaxRate = false.obs;
  RxBool suffixIconShow = RxBool(false);

  Rxn<CustomerEntity> selectedCustomer = Rxn<CustomerEntity>();
  Rxn<SiteEntity> selectedSite = Rxn<SiteEntity>();
  RxString customerId = ''.obs;
  Rxn customerIdValue = Rxn<int>();
  RxString partsLibraryId = ''.obs;
  RxString editPartsLibraryId = ''.obs;
  RxString searchCustomer = ''.obs;
  RxString searchSite = ''.obs;
  var customerDropDownItems = <DropDownItem>[].obs;
  var siteDropDownItems = <DropDownItem>[].obs;
  var addressDropDownItems = <DropDownItem>[].obs;
  var isTextFieldEnabled = false.obs;
  var description = ''.obs;

  /// Initial values
  String partName = 'Part';
  String notes = 'notes';
  String terms = 'terms';
  String addPartQuantityEditingControllerText = "0.00";
  String addCostPerUnitEditingControllerText = "0.00";
  String addSellPerUnitEditingControllerText = "0.00";
  String addDiscountedByEditingControllerText = "0.00";
  String addTaxRateEditingControllerText = "No Tax (0.00%)";

  ///Invoice Costing
  RxDouble totalCost = 0.0.obs;
  RxDouble totalSell = 0.0.obs;
  RxDouble totalDiscount = 0.0.obs;
  RxDouble totalVatAmount = 0.0.obs;
  RxDouble totalIncludingVAT = 0.0.obs;
  RxDouble totalExcludingVAT = 0.0.obs;

  ///Create Invoice
  late String? invoiceNumber;
  late String? invoiceId;
  var isButtonEnabled = false.obs;
  var errorMessages = <String, String?>{}.obs;
  var isInvalidFields = <String, bool>{}.obs;
  Color backgroundColor = AppColors.white;
  double editPartVATPerUnit = 0.0;
  double addPartVATPerUnit = 0.0;

  /// Part Form
  var partsLibrary = <DropDownItem>[].obs;
  var partsFromLibrary = <DropDownItem>[].obs;
  var taxRates = <DropDownItem>[].obs;
  var partsList = <Part>[].obs;
  PartLibraryEntity? currentLibraryPart;
  PartEntity? currentPart;
  TaxRateEntity? currentTaxRate;
  RxBool addUsePartFromLibrarySwitchStatus = false.obs;

  // Default nominal code
  String defaultNominalCodeId = '';
  String defaultNominalCode = '';

  final GlobalKey customerTypeKey = GlobalKey();
  final GlobalKey sellingRateTypeKey = GlobalKey();
  final GlobalKey accountManagerTypeKey = GlobalKey();
  final GlobalKey tagsTypeKey = GlobalKey();
  final GlobalKey telephoneTypeKey = GlobalKey();
  RxString defaultSelectedCountry = RxString('US');
  RxString defaultMainContactSelectedCountry = RxString('US');
  final GlobalKey buttonKey = GlobalKey();
  RxBool siteNameValidationState = RxBool(false);
  var listOfCustomerTypeEntity = RxList<CustomerTypeEntity>();
  var sellingRatesTypeEntity = RxList<CustomerTypeEntity>();
  var accountManagerTypeEntity = RxList<CustomerTypeEntity>();
  var siteAreasTypeEntity = RxList<CustomerTypeEntity>();
  var customerTagsEntity = RxList<CustomerTagsEntity>();

  var defaultSelectedCountryItem = Rxn<Country>();
  var defaultMainContactSelectedCountryItem = Rxn<Country>();

  var showAccountManagerLoader = RxBool(false);
  var showCustomerType = RxBool(false);
  var showSellingRateType = RxBool(false);
  var showSiteAreasTypeLoader = RxBool(false);
  var showCustomerTagsLoader = RxBool(false);
  var autoGenerateSite = RxBool(true);
  var latitude = RxDouble(0.0);
  var longitude = RxDouble(0.0);

  RxBool showPartNameField = RxBool(false);
  RxBool showPartName = RxBool(true);
  bool isCustomerDialogOpen = false;
  bool isSiteDialogOpen = false;
  final ScrollController scrollController = ScrollController();

  Rxn<CreateSiteEntity> createSiteEntity = Rxn<CreateSiteEntity>();
  Rxn<CustomerTypeEntity> selectedAccountManagerTypeEntity =
      Rxn<CustomerTypeEntity>();
  Rxn<CustomerTypeEntity> selectedSellingRateTypeEntity =
      Rxn<CustomerTypeEntity>();
  Rxn<CustomerTypeEntity> selectedAreaTypeEntity = Rxn<CustomerTypeEntity>();
  Rxn<CustomerTypeEntity> selectedCustomerTypeEntity =
      Rxn<CustomerTypeEntity>();

  final TextEditingController customerTypeTextEditingController =
      TextEditingController();
  final TextEditingController sellingRateTextEditingController =
      TextEditingController();
  final TextEditingController customerAccountManagerTextEditingController =
      TextEditingController();
  final TextEditingController siteAccountManagerTextEditingController =
      TextEditingController();
  final TextEditingController siteAreaTextEditingController =
      TextEditingController();
  final TextEditingController areaTextEditingController =
      TextEditingController();

  final TextEditingController siteNameTextEditingController =
      TextEditingController();
  final TextEditingController addressTextEditingController =
      TextEditingController();
  final TextEditingController cityTextEditingController =
      TextEditingController();
  final TextEditingController countryTextEditingController =
      TextEditingController();
  final TextEditingController postCodeTextEditingController =
      TextEditingController();
  final TextEditingController telephoneTextEditingController =
      TextEditingController();
  final TextEditingController siteReferenceTextEditingController =
      TextEditingController();
  final TextEditingController firstNameTextEditingController =
      TextEditingController();
  final TextEditingController lastNameTextEditingController =
      TextEditingController();
  final TextEditingController telephoneContactTextEditingController =
      TextEditingController();
  final TextEditingController emailTextEditingController =
      TextEditingController();
  final TextEditingController jobPositionTextEditingController =
      TextEditingController();
  final TextEditingController tagsTypeTextEditingController =
      TextEditingController();

  final TextEditingController findAddressTextEditingController = TextEditingController();
  /// Loading
  var isLoading = false.obs;

  //Parts
  final TextEditingController addPartSelectOptionTextEditingController =
      TextEditingController();
  final TextEditingController addPartSelectLibraryOptionTextEditingController =
      TextEditingController();
  final TextEditingController addPartQuantityTextEditingController =
      TextEditingController();
  final TextEditingController addPartCostPerUnitTextEditingController =
      TextEditingController();
  final TextEditingController addPartSellPerUnitTextEditingController =
      TextEditingController();
  final TextEditingController addPartDiscountedByTextEditingController =
      TextEditingController();
  final TextEditingController addPartSelectTaxRateOptionTextEditingController =
      TextEditingController();

  double get addPartQuantity {
    final text = addPartQuantityTextEditingController.text;
    return double.tryParse(text) ?? 0;
  }

  void setAddPartQuantity(double value) {
    addPartQuantityTextEditingController.text = value.toStringAsFixed(2);
  }

  double get addPartCostPerUnit {
    final text = addPartCostPerUnitTextEditingController.text;
    return double.tryParse(text.toString()) ?? 0.0;
  }

  void setCostUnit(double value) {
    addPartCostPerUnitTextEditingController.text = value.toStringAsFixed(2);
  }

  double get addPartSellPerUnit {
    final text = addPartSellPerUnitTextEditingController.text;
    return double.tryParse(text) ?? 0.0;
  }

  void setSellUnit(double value) {
    addPartSellPerUnitTextEditingController.text = value.toStringAsFixed(2);
  }

  double get addPartDiscountPerUnit {
    final text = addPartDiscountedByTextEditingController.text;
    return double.tryParse(text) ?? 0.0;
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    //customer form
    customerOptionTextEditingController.text = '';
    siteOptionTextEditingController.text = '';
    invoiceToTextEditingController.text = '';
    accountNumberTextEditingController.text = '';
    deliveryLocationTextEditingController.text = '';
    descriptionTextEditingController.text = description.value;
    descriptionTextEditingController.addListener(() {
      description.value = descriptionTextEditingController.text;
      if (description.value.trim().isEmpty) {
        isInvalidFields['PartName'] = true;
        errorMessages['PartName'] = 'This field is required';
      } else {
        isInvalidFields.remove('PartName');
        errorMessages.remove('PartName');
      }
    });
    //parts
    addPartQuantityTextEditingController.text =
        addPartQuantityEditingControllerText;
    addPartCostPerUnitTextEditingController.text =
        addCostPerUnitEditingControllerText;
    addPartSellPerUnitTextEditingController.text =
        addSellPerUnitEditingControllerText;
    addPartDiscountedByTextEditingController.text =
        addDiscountedByEditingControllerText;
    addPartSelectTaxRateOptionTextEditingController.text =
        addTaxRateEditingControllerText;

    await fetchCustomers('');
    await fetchPartsLibrary();

    _updateTotals();
    ever(partsList, (_) => _updateTotals());

    ever(partsList, (_) => _updateButtonState());
    _updateButtonState();

    ever(description, (_) => _updateButtonState());
    _updateButtonState();

    ever(selectedCustomer, (_) => _updateButtonState());
    _updateButtonState();

    ever(selectedSite, (_) => _updateButtonState());
    _updateButtonState();

    fetchNominalCodeList();
  }

  Future<List<DropDownItem>> fetchCustomers(String searchTerm,
      {bool isReloadLoadCustomer = false}) async {
    try {
      isLoadingCustomer.value = true;
      final customers = await fetchCustomersUseCase.execute(searchTerm);
      final dropdownData = customers.map((customer) {
        return DropDownItem(
          title: customer?.customerName ?? 'Customer',
          subtitle: customer?.address1 ?? 'Customer Address',
          model: customer,
        );
      }).toList();

      if (!isReloadLoadCustomer) {
        customerDropDownItems.value = dropdownData;
      }
      isLoadingCustomer.value = false;
      return dropdownData;
    } catch (e) {
      //
      isLoadingCustomer.value = false;
      return List.empty();
    }
  }

  Future<void> fetchNominalCodeList() async {
    final listNominalCode = await getNominalCodeUseCase.execute();
    if (listNominalCode != null && listNominalCode.isNotEmpty) {
      final defaultNominalCodeEntity = listNominalCode.firstWhere(
        (entity) => entity.isDefault == true,
        orElse: () => listNominalCode[0],
      );

      defaultNominalCode = defaultNominalCodeEntity.code;
      defaultNominalCodeId = defaultNominalCodeEntity.id;
    }
  }

  Future<void> fetchSites({String searchFilter = ''}) async {
    try {
      isLoadingSite.value = true;
      final sites = await fetchSitesUseCase.execute(SearchSiteRequest(
        searchFilter: searchFilter,
        customerId: customerId.value,
      ));
      siteDropDownItems.value = sites.map((site) {
        return DropDownItem(
          title: site?.customer ?? '',
          subtitle: site?.description ?? '',
          model: site,
        );
      }).toList();
    } catch (e) {
      //
    }
    isLoadingSite.value = false;
  }

  Future<void> fetchPartsLibrary([RxBool? isLoading]) async {
    try {
      isLoading?.value = true;
      final partsLibraryData = await fetchPartLibraryUseCase.execute();
      partsLibrary.value = partsLibraryData.map((partLibrary) {
        return DropDownItem(
          title: partLibrary?.description ?? '',
          subtitle: null, // Optionally, can be null if not needed
          model: partLibrary, // Full model for selection
        );
      }).toList();
    } catch (e) {
      //
    }
    isLoading?.value = false;
  }

  Future<void> fetchParts(String partLibraryId, RxBool isLoading) async {
    try {
      isLoading.value = true;
      final partsData = await fetchPartsUseCase.execute(partLibraryId);
      partsFromLibrary.value = partsData
          .where((part) =>
              (part?.description ?? '').isNotEmpty &&
              (part?.partLibraryId != null))
          .map((part) {
        return DropDownItem(
          title: part?.description ?? '',
          subtitle: null, // Optionally, can be null if not needed
          model: part, // Full model for selection
        );
      }).toList();
    } catch (e) {
      //
    }
    isLoading.value = false;
  }

  Future<void> fetchTaxRates(RxBool isLoading) async {
    try {
      isLoading.value = true;
      final taxRatesData = await fetchTaxRateUseCase.execute();
      taxRates.value = taxRatesData.map((taxRate) {
        return DropDownItem(
          title: taxRate?.description ?? '',
          subtitle: null, // Optionally, can be null if not needed
          model: taxRate, // Full model for selection
        );
      }).toList();
    } catch (e) {
      //
    }
    isLoading.value = false;
  }

  void onRadioCustomerSelected(String value) {
    if (value == LocaleKeys.addDirectSale_existing_customer.tr) {
      isTextFieldEnabled.value = false;
      customerOptionTextEditingController.text = '';
      siteOptionTextEditingController.text = '';
      setWalkInCustomer('');
      setSiteEntity('');
      OverlayManager().overlayDropDownWidget.removeOverlay();
      backgroundColor = AppColors.white;
    } else {
      isTextFieldEnabled.value = true;
      customerOptionTextEditingController.text = 'Direct Sales';
      siteOptionTextEditingController.text = 'Direct Sales';
      setWalkInCustomer('Direct Sales');
      setSiteEntity('Direct Sales');
      backgroundColor = AppColors.greyFEF;
      customerId.value = '';
      OverlayManager().overlayDropDownWidget.removeOverlay();
      isInvalidFields['customer'] = false;
      errorMessages['customer'] = '';
      isInvalidFields['site'] = false;
      errorMessages['site'] = '';
    }
  }

  void updateDescription(String newDescription) {
    description.value = newDescription;
  }

  void setCustomerText(CustomerEntity customer) {
    customerOptionTextEditingController.text = customer.customerName!;
    customerIdValue.value = customer.id;
  }

  void setSiteText(String site) {
    siteOptionTextEditingController.text = site;
  }

  void setPartText(String part) {
    addPartSelectOptionTextEditingController.text = part;
  }

  void setPartLibraryText(String library) {
    addPartSelectLibraryOptionTextEditingController.text = library;
  }

  void setTaxRateValue(double? taxRateVal) {
    addPartVATPerUnit = taxRateVal!;
  }

  void setEditTaxRateValue(double? taxRateVal) {
    editPartVATPerUnit = taxRateVal!;
  }

  void setTaxRateText(String? taxRateDescription) {
    addPartSelectTaxRateOptionTextEditingController.text = taxRateDescription!;
  }

  void setWalkInCustomer(String customerName) {
    CustomerEntity walkInCustomer = CustomerEntity(customerName: customerName);
    selectedCustomer.value = walkInCustomer;
  }

  void setSiteEntity(String siteName) {
    SiteEntity walkInCustomer = SiteEntity(customer: siteName);
    selectedSite.value = walkInCustomer;
  }

  void clearPartForm() {
    currentPart = null;
    currentLibraryPart = null;
    currentTaxRate = null;
    addPartQuantityTextEditingController.clear();
    addPartSelectOptionTextEditingController.clear();
    addPartSelectLibraryOptionTextEditingController.clear();
    addPartCostPerUnitTextEditingController.clear();
    addPartSellPerUnitTextEditingController.clear();
    addPartDiscountedByTextEditingController.clear();
    addPartSelectTaxRateOptionTextEditingController.clear();
    addUsePartFromLibrarySwitchStatus.value = false;
    partsLibraryId.value = '';
  }

  void updatePart(Part updatedPart, int partIndex) {
    partsList[partIndex] = updatedPart;
    update();
  }

  void deletePart(int index) {
    partsList.removeAt(index);
  }

  void validateInput(
    String fieldName,
    String prefix,
    String value, {
    num minValue = 0,
    String emptyMessage = 'This field is required.',
    String invalidMessage = 'Value cannot be less than ',
    String discountInvalidMessage = 'Discount cannot exceed total price.',
    double? totalPrice,
  }) {
    // Check if the value is empty
    if (value.isEmpty) {
      isInvalidFields[fieldName] = true;
      errorMessages[fieldName] = emptyMessage;
      return;
    }

    if (!value.isNumericOnly) {
      isInvalidFields[fieldName] = true;
      errorMessages[fieldName] = "Enter numeric value only";
      return;
    }

    // Convert the value to a double
    double? numericValue = double.tryParse(value);

    // Check if the quantity is less than the minimum value
    if (numericValue != null && numericValue < minValue) {
      isInvalidFields[fieldName] = true;
      errorMessages[fieldName] = '$invalidMessage $minValue.';
    } else if (fieldName == '${prefix}Discount' && totalPrice != null) {
      // Additional validation for discount field
      if (numericValue != null && numericValue > totalPrice) {
        isInvalidFields[fieldName] = true;
        errorMessages[fieldName] = discountInvalidMessage;
      } else {
        // Clear error state if valid
        isInvalidFields[fieldName] = false;
        errorMessages[fieldName] = '';
      }
    } else {
      // Clear error state if valid
      isInvalidFields[fieldName] = false;
      errorMessages[fieldName] = '';
    }
  }

  void fillDataFromPartEntity(PartEntity part) {
    setPartText(part.description);
    currentPart = part;
    setAddPartQuantity(part.quantity.toDouble());
    setSellUnit(part.sellPrice.toDouble());
    setCostUnit(part.price.toDouble());
  }

  Map<String, double> calculateTotals() {
    double totalCost = 0.0;
    double totalSell = 0.0;
    double totalDiscount = 0.0;
    double totalVAT = 0.0;

    for (Part part in partsList) {
      double quantity = part.partQuantity;
      double costPerUnit = part.costPerUnit;
      double sellPerUnit = part.sellPerUnit;
      double discount = part.discountedBy;
      double vatRate = part.taxRate;

      // Update totals
      totalCost += quantity * costPerUnit;
      totalSell += quantity * sellPerUnit;
      totalDiscount += discount;

      // Calculate VAT for each part and accumulate it
      double totalBeforeVAT = (sellPerUnit * quantity) - discount;
      totalVAT += (totalBeforeVAT * vatRate) / 100;
    }

    // Total excluding VAT
    double totalExcludingVAT = totalSell - totalDiscount;

    // Total including VAT
    double totalIncludingVAT = totalExcludingVAT + totalVAT;

    return {
      'totalCost': totalCost,
      'totalSell': totalSell,
      'totalDiscount': totalDiscount,
      'totalVat': totalVAT,
      'totalExcludingVAT': totalExcludingVAT,
      'totalIncludingVAT': totalIncludingVAT,
    };
  }

  double calculateVATAmountInvoice(
      double sellPrice, double quantity, double discount, double vatRate) {
    // Step 1: Calculate Total Before VAT
    double totalBeforeVAT = (sellPrice * quantity) - discount;

    // Step 2: Calculate VAT Amount
    double vatAmount = (totalBeforeVAT * vatRate) / 100;

    return vatAmount;
  }

  double calculateTotalAmountInvoice(
      double sellPrice, double quantity, double discount, double vatRate) {
    // Step 1: Calculate Total Before VAT
    double totalBeforeVAT = (sellPrice * quantity) - discount;

    // Step 2: Calculate VAT Amount
    double vatAmount = (totalBeforeVAT * vatRate) / 100;

    // Step 3: Calculate Total Amount Including VAT
    double totalAmount = totalBeforeVAT + vatAmount;

    return totalAmount;
  }

  Future<bool> isInvalidCustomerForm() async {
    var isInvalidValue = false;
    if (!isTextFieldEnabled.value) {
      if (selectedCustomer.value == null ||
          selectedCustomer.value?.customerName?.trim().isEmpty == true) {
        isInvalidValue = true;
        isInvalidFields['customer'] = true;
        errorMessages['customer'] = 'This field is required';
      }
      if (selectedSite.value == null ||
          selectedSite.value?.customer?.trim().isEmpty == true) {
        isInvalidValue = true;
        isInvalidFields['site'] = true;
        errorMessages['site'] = 'This field is required';
      }
    }
    if (description.value.trim().isEmpty == true) {
      isInvalidValue = true;
      isInvalidFields['PartName'] = true;
      errorMessages['PartName'] = 'This field is required';
    }

    if (invoiceToTextEditingController.text.trim().length >
        TextConstants.maximumTextLength) {
      isInvalidValue = true;
    }

    if (accountNumberTextEditingController.text.trim().length >
        TextConstants.maximumTextLength) {
      isInvalidValue = true;
    }

    if (deliveryLocationTextEditingController.text.trim().length >
        TextConstants.maximumTextLength) {
      isInvalidValue = true;
    }

    if (descriptionTextEditingController.text.trim().length >
        TextConstants.maximumDescriptionLength) {
      isInvalidValue = true;
    }

    // Validate Part Form before creating new invoice
    var partItem = await collectPartItem();
    if (await validatePartItem(partItem, 'add') != null) {
      isInvalidValue = true;
    }

    return isInvalidValue;
  }

  Future<Map<String, String?>?> validatePartItem(
      Part part, String prefix) async {
    // Initialize a map to hold validation errors
    Map<String, String?> errors = {};

    // Check if part is used from library and validate accordingly
    if (part.usePartFromLibrary) {
      if (part.partEntity == null) {
        errors['${prefix}Part'] = 'This field is required';
        isInvalidFields['${prefix}Part'] = true;
      }
      if (part.partLibraryEntity == null) {
        errors['${prefix}PartLibrary'] = 'This field is required';
        isInvalidFields['${prefix}PartLibrary'] = true;
      }
    }

    if (!part.usePartFromLibrary) {
      if (part.partName.isEmpty) {
        errors['PartName'] = "This field is required";
        isInvalidFields['PartName'] = true;
      }
    }

    // Validate quantity
    if (part.partQuantity < 0) {
      errors['${prefix}PartQuantity'] =
          'Part quantity must be greater or equals 0.';
      isInvalidFields['${prefix}PartQuantity'] = true;
    }

    // Validate cost per unit
    if (part.costPerUnit < 0) {
      errors['${prefix}CostPerUnit'] =
          'Cost per unit must be greater or equals 0.';
      isInvalidFields['${prefix}CostPerUnit'] = true;
    }

    // Validate sell per unit
    if (part.sellPerUnit < 0) {
      errors['${prefix}SellPerUnit'] =
          'Sell per unit must be greater or equals 0.';
      isInvalidFields['${prefix}SellPerUnit'] = true;
    }

    // Validate discount
    if (part.discountedBy < 0) {
      errors['${prefix}Discount'] =
          'Discounted value must be greater or equals 0.';
      isInvalidFields['${prefix}Discount'] = true;
    }

    double totalSellPricePart = part.partQuantity * part.sellPerUnit;
    if (part.discountedBy > totalSellPricePart) {
      errors['${prefix}Discount'] = 'Discount must be less than sell price';
      isInvalidFields['${prefix}Discount'] = true;
    }

    // Validate additional input fields if part library row is shown
    if (addUsePartFromLibrarySwitchStatus.value) {
      if (addPartSelectOptionTextEditingController.text.trim().isEmpty) {
        errors['${prefix}PartSelectOption'] = 'This field is required';
        isInvalidFields['${prefix}PartSelectOption'] = true;
      }
      if (addPartSelectLibraryOptionTextEditingController.text.trim().isEmpty) {
        errors['${prefix}PartSelectLibrary'] = 'This field is required';
        isInvalidFields['${prefix}PartSelectLibrary'] = true;
      }
    }

    // Update the error messages
    errorMessages.value = errors;

    // Return errors or null if valid
    return errors.isNotEmpty ? errors : null;
  }

  Future<Part> collectPartItem() async {
    PartEntity? partEntity = currentPart;
    PartLibraryEntity? partLibraryEntity = currentLibraryPart;
    final taxRateEntity = currentTaxRate;
    double totalAmountInvoice = calculateTotalAmountInvoice(addPartSellPerUnit,
        addPartQuantity, addPartDiscountPerUnit, addPartVATPerUnit);

    if (addUsePartFromLibrarySwitchStatus.value) {
      partName = currentPart?.description ?? '';
    } else {
      partName = description.value;
    }

    Part addPart = Part(
      partQuantity: addPartQuantity,
      costPerUnit: addPartCostPerUnit,
      sellPerUnit: addPartSellPerUnit,
      discountedBy: addPartDiscountPerUnit,
      partName: partName,
      taxRate: taxRateEntity?.value ?? 0,
      usePartFromLibrary: addUsePartFromLibrarySwitchStatus.value,
      partEntity: partEntity,
      partLibraryEntity: partLibraryEntity,
      taxRateEntity: taxRateEntity,
      total: totalAmountInvoice,
    );

    return addPart;
  }

  Future<void> addPart() async {
    var partItem = await collectPartItem();

    if (await validatePartItem(partItem, 'add') != null) {
      return;
    }
    partsList.add(partItem);
    clearPartForm();
    errorMessages.clear();
    isInvalidFields.clear();
  }

  Future<bool> createInvoice() async {
    try {
      showLoadingIndicator();
      partsList.add(await collectPartItem());
      List<CreateInvoiceLines> invoiceLines =
          generateInvoiceLinesFromParts(partsList);
      final request = CreateInvoiceRequest(
        tenantId: AppConfig.shared.tenantId,
        invoiceNumber: Util.getRandomString(8),
        accountNumber: accountNumber,
        address1: selectedCustomer.value?.address1 ?? '',
        address2: selectedCustomer.value?.address2 ?? '',
        address3: selectedCustomer.value?.address3 ?? '',
        address4: selectedCustomer.value?.address4 ?? '',
        addressName: selectedCustomer.value?.address4 ?? '',
        customerId: selectedCustomer.value?.customerId ?? '',
        customerName: selectedCustomer.value?.customerName ?? '',
        customerAddress1: selectedCustomer.value?.address1 ?? '',
        customerAddress2: selectedCustomer.value?.address2 ?? '',
        customerAddress3: selectedCustomer.value?.address3 ?? '',
        customerAddress4: selectedCustomer.value?.address4 ?? '',
        customerPostcode: selectedCustomer.value?.postCode ?? '',
        deliveryLocation: deliveryLocation,
        description: description.value,
        discountAmount: totalDiscount.value,
        invoiceHeader: description.value,
        invoiceTo: invoiceTo,
        notes: notes,
        raisedBy: AppStorage.instance.userName ?? '',
        siteId: selectedSite.value?.customerId ?? '',
        siteName: selectedSite.value?.customer ?? '',
        siteAddress1: selectedSite.value?.address1 ?? '',
        siteAddress2: selectedSite.value?.address2 ?? '',
        siteAddress3: selectedSite.value?.address3 ?? '',
        siteAddress4: selectedSite.value?.address4 ?? '',
        sitePostcode: selectedSite.value?.postCode ?? '',
        subtotal: totalIncludingVAT.value,
        terms: terms,
        totalExcludeVAT: totalExcludingVAT.value,
        vatAmount: totalVatAmount.value,
        userId: AppStorage.instance.userId ?? 0,
        postcode: selectedCustomer.value?.postCode ?? '',
        lines: invoiceLines,
      );

      final response = await createInvoiceUseCase.execute(request);

      if (response != null) {
        invoiceNumber = response.invoiceNumber!;
        invoiceId = response.uniqueId.toString();
        if (invoiceNumber != null && invoiceId != null) {
          return true;
        }
      }
      hideLoadingIndicator();
    } catch (e) {
      showSnackBar(description: e.toString());
    } finally {
      hideLoadingIndicator();
    }
    return false;
  }

  /// google place auto complete are

  Future<void> makeSuggestion(String input) async {
    if (input.trim().isEmpty) {
      addressDropDownItems.clear();
      return;
    }
    SearchPlaceRequest request = SearchPlaceRequest(
        tokenFroSession:
            AppStorage.instance.clientId ?? Util.getRandomString(8),
        input: input);
    isLoading.value = true;
    try {
      final result = await makeAddressSuggestionUseCase.execute(request);
      if (result != null && result.predictions.isNotEmpty) {
        addressDropDownItems.value = result.predictions.map((value) {
          return DropDownItem(
            title: value.description ?? '',
            subtitle: '',
            model: value,
          );
        }).toList();
      }

      isLoading.value = false;
    } on BaseErrorEntity {
      ///Log event
      isLoading.value = false;
    }
  }

  Future<void> getPlaceDetail({required String placeId}) async {
    isLoading.value = true;
    try {
      final result = await getPlaceDetailUseCase.execute(placeId);
      if (result != null && result.result != null) {
        /// Handle place detail
        List<AddressComponentEntity> address = result.result!.addressComponents;
        String street1 = '';
        String street2 = '';
        String town = '';
        String postCode = '';
        for (var element in address) {
          if (element.types.isNotEmpty) {
            switch (element.types[0]) {
              case 'street_number':
                street1 += '${element.longName}, ';
                break;
              case 'route':
                street1 += '${element.longName}';
                break;
              case 'administrative_area_level_1':
                town += '${element.longName}, ';
                break;
              case 'administrative_area_level_2':
                town += '${element.longName}, ';
                break;
              case 'country':
                town += '${element.longName}';
                break;
              case 'postal_code':
                postCode = element.longName ?? '';
                break;
            }
          }
        }

        int lastCommaIndex = town.lastIndexOf(',');
        String country = town.substring(lastCommaIndex + 1).trim();

        latitude.value =  result.result?.geometryEntity?.location?.lat ?? 0.0;
        longitude.value =  result.result?.geometryEntity?.location?.lng ?? 0.0;

        siteNameTextEditingController.text = result.result?.name ?? '';
        cityTextEditingController.text = town;
        countryTextEditingController.text = country;
        addressTextEditingController.text = result.result?.formattedAddress ?? '';


        AddressEntity addressEntity = AddressEntity(
          street1: street1,
          street2: street2,
          town: town,
          postCode: postCode,
        );
        await setAddressValue(addressEntity);
      }

      isLoading.value = false;
    } on BaseErrorEntity {
      ///Log event
      isLoading.value = false;
    }
  }

  Future<void> setAddressValue(AddressEntity addressEntity) async {}

  Future<void> reset() async {
    //reset customer form
    customerOptionTextEditingController.clear();
    siteOptionTextEditingController.clear();
    invoiceToTextEditingController.clear();
    accountNumberTextEditingController.clear();
    deliveryLocationTextEditingController.clear();
    descriptionTextEditingController.clear();
    description.value = '';
    selectedCustomer.value = null;
    selectedSite.value = null;
    customerDropDownItems.clear();
    searchCustomer.value = '';
    searchSite.value = '';
    siteDropDownItems.clear();
    customerId.value = '';
    _resetOptionToExistingCustomer();

    // reset part form
    addPartQuantityTextEditingController.clear();
    addPartCostPerUnitTextEditingController.clear();
    addPartSellPerUnitTextEditingController.clear();
    addPartDiscountedByTextEditingController.clear();
    addPartSelectOptionTextEditingController.clear();
    addPartSelectLibraryOptionTextEditingController.clear();
    addPartSelectTaxRateOptionTextEditingController.clear();
    partsList.clear();
    clearPartForm();

    // reset error state
    errorMessages.clear();
    isInvalidFields.clear();

    ever(partsList, (_) => _updateTotals());
    _updateTotals();

    ever(description, (_) => _updateButtonState());
    _updateButtonState();

    ever(selectedCustomer, (_) => _updateButtonState());
    _updateButtonState();

    ever(selectedSite, (_) => _updateButtonState());
    _updateButtonState();
  }

  List<CreateInvoiceLines> generateInvoiceLinesFromParts(List<Part> parts) {
    return parts.map((part) {
      return CreateInvoiceLines(
        description: part.partName,
        qty: part.partQuantity,
        costPerUnit: part.costPerUnit,
        sellPerUnit: part.sellPerUnit,
        discountAmount: part.discountedBy,
        vatRate: part.taxRate,
        total: part.total,
        taxCodeId: part.taxRateEntity?.code,
        taxCodeDescription: part.taxRateEntity?.description ?? '',
        nominalCodeId: defaultNominalCodeId,
        nominalCode: defaultNominalCode,
        nominalCodeDescription: null,
      );
    }).toList();
  }

  void _updateTotals() {
    final totals = calculateTotals();

    totalCost.value = totals['totalCost']!;
    totalSell.value = totals['totalSell']!;
    totalDiscount.value = totals['totalDiscount']!;
    totalVatAmount.value = totals['totalVat']!;
    totalExcludingVAT.value = totals['totalExcludingVAT']!;
    totalIncludingVAT.value = totals['totalIncludingVAT']!;
  }

  void _updateButtonState() {
    final a = partsList.isNotEmpty;
    final b = description.isNotEmpty;
    final c = selectedCustomer.value != null &&
        selectedCustomer.value!.customerName != null &&
        selectedCustomer.value!.customerName!.isNotEmpty;
    final d = selectedSite.value != null &&
        selectedSite.value!.customer != null &&
        selectedSite.value!.customer!.isNotEmpty;
    isButtonEnabled.value = a && b && c && d;
  }

  void _resetOptionToExistingCustomer() {
    selectedOption = LocaleKeys.addDirectSale_existing_customer.tr;
    onRadioCustomerSelected(selectedOption);
  }

  /// Customer type dialog.
  Future<void> addCustomer() async {
    OverlayManager().overlayDropDownWidget.removeOverlay();
    if (isCustomerDialogOpen) return;

    isCustomerDialogOpen = true;
    defaultSelectedFlag();
    await getCustomerTagsList();
    await Get.dialog(
      const AddCustomerDialog(),
      barrierDismissible: false,
    ).whenComplete(() {
      isCustomerDialogOpen = false;
    },);
  }

  Future<void> addSite(BuildContext context) async {
     OverlayManager().overlayDropDownWidget.removeOverlay();
    if (customerIdValue.value == null) {
      return Util.showFailedToast(
          message: 'Please select customer before adding a site.',
          context: context);
    }

    if (isSiteDialogOpen) return;

    isSiteDialogOpen = true;

    defaultSelectedFlag();
    await getSiteTagsList();
    await Get.dialog(
      const AddSiteDialog(),
      barrierDismissible: false, // Prevent closing by tapping outside
    ).whenComplete(() {
      isSiteDialogOpen = false;
    },);
  }

  void defaultSelectedFlag() {
    defaultSelectedCountry.value = Util.countryCodeToEmoji('US');
    defaultMainContactSelectedCountry.value = Util.countryCodeToEmoji('US');
  }

  Future<void> createSite(BuildContext context) async {
    siteNameValidationState.value = siteNameTextEditingController.text.isEmpty;
    if (siteNameValidationState.value) {
      isInvalidFields['customerName'] = true;
      errorMessages['customerName'] = 'This field is required';
      return;
    } else {
      showLoadingIndicator();
      createSiteEntity.value = CreateSiteEntity(
        latitude: latitude.value,
        longitude: longitude.value,
        name: siteNameTextEditingController.text,
        userId: 2,
        customerId: customerIdValue.value,
        address1: addressTextEditingController.text,
        address2: siteAreaTextEditingController.text,
        address3: cityTextEditingController.text,
        address4: countryTextEditingController.text,
        postcode: postCodeTextEditingController.text,
        telephone:
            '+${defaultSelectedCountryItem.value?.phoneCode ?? '1'}${telephoneTextEditingController.text}',
        accountManagerId: selectedAccountManagerTypeEntity.value?.id,
        areaId: selectedAreaTypeEntity.value?.id,
        customReference: siteReferenceTextEditingController.text,
        tagIds: getSelectedTags(),
        contactFirstName: firstNameTextEditingController.text,
        contactLastName: lastNameTextEditingController.text,
        contactTelephone:
            '+${defaultMainContactSelectedCountryItem.value?.phoneCode ?? '1'}${telephoneContactTextEditingController.text}',
        contactEmail: emailTextEditingController.text,
        contactPosition: jobPositionTextEditingController.text,
      );
      try {
        await createSiteUseCase.execute(
          CreateSiteUseCaseParams(
            entity: createSiteEntity.value ?? CreateSiteEntity(),
          ),
        );
        Util.showSuccessToast(
            message: 'Site created successfully.', context: context);
        resetCreateSite();
        hideLoadingIndicator();
        Get.back();
      } catch (error) {
        hideLoadingIndicator();
        Util.showFailedToast(message: error.toString(), context: context);
      }
    }
  }

  Future<void> createCustomer(BuildContext context) async {
    siteNameValidationState.value = siteNameTextEditingController.text.isEmpty;
    if (siteNameValidationState.value) {
      isInvalidFields['customerName'] = true;
      errorMessages['customerName'] = 'This field is required';
    } else {
      showLoadingIndicator();
      createSiteEntity.value = CreateSiteEntity(
        latitude: latitude.value,
        longitude: longitude.value,
        name: siteNameTextEditingController.text,
        address1: addressTextEditingController.text,
        address2: siteAreaTextEditingController.text,
        address3: cityTextEditingController.text,
        address4: countryTextEditingController.text,
        postcode: postCodeTextEditingController.text,
        telephone: '+${defaultSelectedCountryItem.value?.phoneCode ?? '1 '}${telephoneTextEditingController.text}',
        customerId:  selectedCustomerTypeEntity.value?.id,
        customReference: siteReferenceTextEditingController.text,
        accountNumber: accountNumberTextEditingController.text,
        sellingRateId: selectedSellingRateTypeEntity.value?.id,
        accountManagerId: selectedAccountManagerTypeEntity.value?.id,
        tagIds: getSelectedTags(),
        contactFirstName: firstNameTextEditingController.text,
        contactLastName: lastNameTextEditingController.text,
        contactTelephone:'+${defaultMainContactSelectedCountryItem.value?.phoneCode ?? '1 '}${telephoneContactTextEditingController.text}',
        contactEmail: emailTextEditingController.text,
        contactPosition: jobPositionTextEditingController.text,
        autoGenerateSiteIsEnabled: autoGenerateSite.value
      );
      try {
        final result = await createCustomerUseCase.execute(
          CreateCustomerUseCaseParams(
            entity: createSiteEntity.value ?? CreateSiteEntity(),
          ),
        );
        selectedCustomer.value =
            CustomerEntity.fromCreateCustomerResponse(result);
        setCustomerText(selectedCustomer.value!);
        isInvalidFields['customer'] = false;
        errorMessages['customer'] = '';
        selectedSite.value = SiteEntity.fromCreateCustomerResponse(result);
        setSiteText(result.siteName ?? '');
        isInvalidFields['site'] = false;
        errorMessages['site'] = '';
        customerId.value = result.customerId.toString();
        Util.showSuccessToast(
            message: 'Customer created successfully.', context: context);
        resetCreateSite();
        hideLoadingIndicator();
        Get.back();
      } catch (error) {
        hideLoadingIndicator();
        Util.showFailedToast(message: error.toString(), context: context);
      }
    }
  }

  List<String?> getSelectedTags() {
    return customerTagsEntity
        .where((tag) => tag.isSelected)
        .map((tag) => tag.id)
        .toList();
  }

  Future<void> fetchCustomerTypeList() async {
    try {
      showCustomerType.value = true;
      final result = await customerTypesUseCase.execute();
      listOfCustomerTypeEntity.value = result ?? <CustomerTypeEntity>[];
      if (listOfCustomerTypeEntity.isNotEmpty) {
        showCustomerType.value = false;
      }
    } catch (error) {
      showSnackBar(description: error.toString());
    }
  }

  Future<void> sellingRatesTypeList() async {
    try {
      showSellingRateType.value = true;
      final result = await sellingRatesUseCase.execute();
      sellingRatesTypeEntity.value = result ?? <CustomerTypeEntity>[];
      if (sellingRatesTypeEntity.isNotEmpty) {
        showSellingRateType.value = false;
      }
    } catch (error) {
      showSnackBar(description: error.toString());
    }
  }

  Future<void> getAccountManagerTypeList() async {
    try {
      showAccountManagerLoader.value = true;
      final result = await accountManagerUseCase.execute();
      accountManagerTypeEntity.value = result ?? <CustomerTypeEntity>[];
      if (accountManagerTypeEntity.isNotEmpty) {
        showAccountManagerLoader.value = false;
      }
    } catch (error) {
      showSnackBar(description: error.toString());
    }
  }

  Future<void> getSiteAreasTypeList() async {
    try {
      showSiteAreasTypeLoader.value = true;
      final result = await siteAreasUseCase.execute();
      siteAreasTypeEntity.value = result ?? <CustomerTypeEntity>[];
      if (siteAreasTypeEntity.isNotEmpty) {
        showSiteAreasTypeLoader.value = false;
      }
    } catch (error) {
      showSnackBar(description: error.toString());
    }
  }

  Future<bool> scrollToEnd() async {
    await scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );

    if (scrollController.position.atEdge && scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      return true;
    } else {
      return false;
    }
  }

  Future<void> getCustomerTagsList() async {
    try {
      showCustomerTagsLoader.value = true;
      final result = await customerTagsUseCase.execute();
      customerTagsEntity.value = result ?? <CustomerTagsEntity>[];
      if (customerTagsEntity.isNotEmpty) {
        showCustomerTagsLoader.value = false;
      }
    } catch (error) {
      showSnackBar(description: error.toString());
    }
  }

  Future<void> getSiteTagsList() async {
    try {
      showCustomerTagsLoader.value = true;
      final result = await siteTagsUseCase.execute();
      customerTagsEntity.value = result ?? <CustomerTagsEntity>[];
      if(customerTagsEntity.isNotEmpty) {
        showCustomerTagsLoader.value = false;
      }
    } catch (error) {
      showSnackBar(description: error.toString());
    }
  }

  void setCustomerType(CustomerTypeEntity item) {
    customerTypeTextEditingController.text = item.description ?? '';
    selectedCustomerTypeEntity.value = item;
  }

  void setSellingRateType(CustomerTypeEntity item) {
    sellingRateTextEditingController.text = item.description ?? '';
    selectedSellingRateTypeEntity.value = item;
  }

  void setCustomerAccountManager(CustomerTypeEntity item) {
    customerAccountManagerTextEditingController.text = item.description ?? '';
    selectedAccountManagerTypeEntity.value = item;
  }

  void setSiteAccountManager(CustomerTypeEntity item) {
    siteAccountManagerTextEditingController.text = item.description ?? '';
    selectedAccountManagerTypeEntity.value = item;
  }

  void setSiteArea(CustomerTypeEntity item) {
    areaTextEditingController.text = item.description ?? '';
    selectedAreaTypeEntity.value = item;
  }

  Future<void> changeSelectedCountry(Country country) async {
    defaultSelectedCountry.value = Util.countryCodeToEmoji(country.countryCode);
    defaultSelectedCountryItem.value = country;
  }

  Future<void> onCheckboxItemChanged(CustomerTagsEntity item) async {
    final isContained = customerTagsEntity.indexWhere((it) => it == item);
    customerTagsEntity[isContained].isSelected = !item.isSelected;
    update(['customer_tags', 'customer_tags_dialog']);
  }

  Future<void> changeMainContactSelectedCountry(Country country) async {
    defaultMainContactSelectedCountry.value =
        Util.countryCodeToEmoji(country.countryCode);
    defaultMainContactSelectedCountryItem.value = country;
  }

  void isAutoGenerateSite(bool? value) {
    autoGenerateSite.value = value ?? true;
  }

  Future<void> resetCreateSite() async {
    /// clear text editing controllers
    customerTypeTextEditingController.clear();
    sellingRateTextEditingController.clear();
    customerAccountManagerTextEditingController.clear();
    siteAccountManagerTextEditingController.clear();
    siteAreaTextEditingController.clear();
    areaTextEditingController.clear();
    siteNameTextEditingController.clear();
    addressTextEditingController.clear();
    cityTextEditingController.clear();
    countryTextEditingController.clear();
    postCodeTextEditingController.clear();
    telephoneTextEditingController.clear();
    siteReferenceTextEditingController.clear();
    firstNameTextEditingController.clear();
    lastNameTextEditingController.clear();
    telephoneContactTextEditingController.clear();
    emailTextEditingController.clear();
    jobPositionTextEditingController.clear();
    tagsTypeTextEditingController.clear();

    /// clear list
    siteAreasTypeEntity.clear();
    listOfCustomerTypeEntity.clear();
    sellingRatesTypeEntity.clear();
    accountManagerTypeEntity.clear();
    customerTagsEntity.clear();

    /// clear values and entities
    createSiteEntity.value = null;
    selectedAccountManagerTypeEntity.value = null;
    selectedSellingRateTypeEntity.value = null;
    selectedAreaTypeEntity.value = null;
    selectedCustomerTypeEntity.value = null;
    isInvalidFields['customerName'] = false;
    errorMessages['customerName'] = '';
    latitude.value = 0.0;
    latitude.value = 0.0;

  }

  void updateValue(bool value) {
    suffixIconShow.value = value;
    latitude.value = 0.0;
    longitude.value = 0.0;
    siteNameTextEditingController.clear();
    cityTextEditingController.clear();
    countryTextEditingController.clear();
    addressTextEditingController.clear();
  }

  void updateSelectedAddress(DropDownItem entity) {
    var item = entity.model as PredictionEntity;
    findAddressTextEditingController.text = entity.title;
    // Get place details only if placeId is available
    final String? placeId = item.placeId;
    if (placeId != null && placeId.isNotEmpty) {
      getPlaceDetail(placeId: placeId);
    } else {
      if (kDebugMode) {
        print('Invalid placeId');
      }
    }
  }

  @override
  void onClose() {
    customerOptionTextEditingController.dispose();
    siteOptionTextEditingController.dispose();
    invoiceToTextEditingController.dispose();
    accountNumberTextEditingController.dispose();
    deliveryLocationTextEditingController.dispose();
    descriptionTextEditingController.dispose();
    addPartQuantityTextEditingController.dispose();
    addPartCostPerUnitTextEditingController.dispose();
    addPartSellPerUnitTextEditingController.dispose();
    addPartDiscountedByTextEditingController.dispose();

    siteNameTextEditingController.dispose();
    addressTextEditingController.dispose();
    cityTextEditingController.dispose();
    countryTextEditingController.dispose();
    telephoneTextEditingController.dispose();
    firstNameTextEditingController.dispose();
    lastNameTextEditingController.dispose();
    areaTextEditingController.dispose();
    siteAreaTextEditingController.dispose();
    postCodeTextEditingController.dispose();
    siteReferenceTextEditingController.dispose();
    siteAccountManagerTextEditingController.dispose();
    telephoneContactTextEditingController.dispose();
    emailTextEditingController.dispose();
    jobPositionTextEditingController.dispose();
    tagsTypeTextEditingController.dispose();

    scrollController.dispose();

    super.dispose();
  }
}
