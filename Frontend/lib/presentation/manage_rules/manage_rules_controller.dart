import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';
import 'package:smart_form_deployment/domain/usecase/get_assets_class_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_customers_use_case.dart';

import '../../app/config/app_constant.dart';
import '../../app/config/app_enum.dart';
import '../../data/api/request/find_all_form_rules_request.dart';
import '../../di/config_module.dart';
import '../../domain/entity/all_invoice_entity.dart';
import '../../domain/entity/invoice_lines_entity.dart';
import '../../domain/usecase/get_form_rules_use_case.dart';
import '../../domain/usecase/get_job_trade_use_case.dart';
import '../../domain/usecase/get_job_type_use_case.dart';
import '../../domain/usecase/get_sites_use_case.dart';
import '../../generated/locales.g.dart';
import '../widgets/common/loading_indicator.dart';
import '../widgets/common/snack_bar.dart';
import '../widgets/indicator/loading_indicator_widget.dart';
import 'invoice_columns.dart';

class ManageRulesController extends GetxController with ConfigModule {
  ManageRulesController({
    required this.customersUseCase,
    required this.sitesUseCase,
    required this.jobTypeUseCase,
    required this.tradeUseCase,
    required this.assetsClassUseCase,
    required this.formRulesUseCase,
  });

  final GetCustomersUseCase customersUseCase;
  final GetSitesUseCase sitesUseCase;
  final GetJobTypeUseCase jobTypeUseCase;
  final GetJobTradeUseCase tradeUseCase;
  final GetAssetsClassUseCase assetsClassUseCase;
  final GetFormRulesUseCase formRulesUseCase;

  /// Customer
  var customersEntityList = RxList<CustomerEntity>();
  var selectedCustomers = RxList<CustomerEntity>();

  /// Site
  var siteEntityList = RxList<CustomerEntity>();
  var selectedSites = RxList<CustomerEntity>();

  /// job Type
  var jobTypeEntityList = RxList<CustomerEntity>();
  var selectedJobType = RxList<CustomerEntity>();

  /// job Trade
  var jobTradeEntityList = RxList<CustomerEntity>();
  var selectedJobTrade = RxList<CustomerEntity>();

  /// assets class
  var assetsClassEntityList = RxList<CustomerEntity>();
  var selectedAssetsClass = RxList<CustomerEntity>();

  var formRulesEntities = RxList<FormRulesEntity>();

  /// Controller's
  final fromDateController = TextEditingController();
  final toDateController = TextEditingController();
  final searchController = TextEditingController();
  final scrollController = ScrollController();
  final ScrollController scrollControllerCustomer = ScrollController();

  // var customerTagsEntity = RxList<CustomerTagsEntity>();

  var currentPage = PageConstants.defaultPageNumber.obs;
  var rowsPerPage = PageConstants.defaultPageSize.obs;

  FocusNode tagsFocusNode = FocusNode();

  var totalInvoices = RxInt(0);

  /// Filter
  final Rx<Filter> selectedFilter = Rx<Filter>(Filter.lastThirtyDay);
  Filter copySelectedFilter = Filter.lastThirtyDay;

  var formRulesFilterRequest = Rxn<FindAllFormRulesRequest>();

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
      name: 'Rule Name',
      key: ConstantsAllSaleColumnKey.ruleName,
      isChecked: true,
    ),
    InvoiceColumn(
      name: 'Forms',
      key: ConstantsAllSaleColumnKey.forms,
      isChecked: true,
    ),
    InvoiceColumn(
      name: 'Customer',
      key: ConstantsAllSaleColumnKey.customer,
      isChecked: true,
    ),
    InvoiceColumn(
      name: 'Site',
      key: ConstantsAllSaleColumnKey.site,
      isChecked: true,
    ),
    InvoiceColumn(
      name: 'Job Type',
      key: ConstantsAllSaleColumnKey.jobType,
      isChecked: true,
    ),
    InvoiceColumn(
      name: 'Trade',
      key: ConstantsAllSaleColumnKey.trade,
      isChecked: true,
    ),
    InvoiceColumn(
      name: 'Assets',
      key: ConstantsAllSaleColumnKey.assets,
      isChecked: true,
    ),
  ].obs;

  OverlayEntry? overlayEntry;

  // List<String> sampleItems = [
  //   'CD12 Oil Firing',
  //   'CP16 Strength test details',
  //   'CP16 Strength test details',
  //   'CP16 Strength test details',
  //   'CP16 Strength test details',
  //   'CP16 Strength test details',
  //   'CP16 Strength test details',
  //   'CD12 Oil Firing',
  //   'CD12 Oil Firing'
  // ];

  final GlobalKey tagsTypeKey = GlobalKey();
  final GlobalKey siteTypeKey = GlobalKey();
  final GlobalKey jobTypeKey = GlobalKey();
  final GlobalKey jobTradeKey = GlobalKey();
  final GlobalKey jobAssetsKey = GlobalKey();
  final GlobalKey wrapKey = GlobalKey();
  final GlobalKey jobAssetsWrapKey = GlobalKey();
  final GlobalKey tradeWrapKey = GlobalKey();
  final GlobalKey jobWrapKey = GlobalKey();
  final GlobalKey siteWrapKey = GlobalKey();
  final TextEditingController tagsTypeTextEditingController =
      TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _originalColumnsVisibility = List.from(columnsVisibility);
    findAllInvoices();
    getCustomers('');
    getSites('');
    getJobType('');
    getJobTrade('');
    getAssetsClass('');
  }

  void resetColumns() {
    columnsVisibility.assignAll(List.from(_originalColumnsVisibility));
    for (var column in columnsVisibility) {
      column.isChecked.value = true;
    }
  }

  Future<void> getRulesList(String searchFilter) async {
    try {
      showLoadingIndicator();
      final result = await formRulesUseCase.execute(
        GetFormRulesUseCaseParams(
          request: FindAllFormRulesRequest(
            searchTerm: searchFilter,
            pageNumber: currentPage.value,
            pageSize: rowsPerPage.value,
          ),
        ),
      );
      totalInvoices.value = result.totalItems;
      formRulesEntities.value = result.formRulesEntity;
      hideLoadingIndicator();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> getCustomers(String searchFilter) async {
    try {
      showLoadingIndicator();
      final result = await customersUseCase.execute(
        GetCustomersUseCaseParams(searchItem: searchFilter),
      );
      customersEntityList.value = result.map((customer) {
        final isSelected =
            selectedCustomers.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      customersEntityList.addAll(selectedCustomers);
      customersEntityList.refresh();
      hideLoadingIndicator();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> getSites(String searchFilter) async {
    try {
      final result = await sitesUseCase.execute(
        GetSitesUseCaseParams(searchItem: searchFilter),
      );
      siteEntityList.value = result.map((customer) {
        final isSelected =
            selectedSites.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      siteEntityList.addAll(selectedSites);
      siteEntityList.refresh();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> getJobType(String searchFilter) async {
    try {
      final result = await jobTypeUseCase.execute(
        GetJobTypeUseCaseParams(searchItem: searchFilter),
      );
      jobTypeEntityList.value = result.map((customer) {
        final isSelected =
            selectedJobType.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      jobTypeEntityList.addAll(selectedJobType);
      jobTypeEntityList.refresh();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> getJobTrade(String searchFilter) async {
    try {
      final result = await tradeUseCase.execute(
        GetJobTradeUseCaseParams(searchItem: searchFilter),
      );
      jobTradeEntityList.value = result.map((customer) {
        final isSelected = selectedJobTrade
            .any((selected) => selected.uniqueId == customer.uniqueId);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      jobTradeEntityList.addAll(selectedJobTrade);
      jobTradeEntityList.refresh();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> getAssetsClass(String searchFilter) async {
    try {
      final result = await assetsClassUseCase.execute(
        GetAssetsClassUseCaseParams(searchItem: searchFilter),
      );
      assetsClassEntityList.value = result.map((customer) {
        final isSelected =
            selectedAssetsClass.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      assetsClassEntityList.addAll(selectedAssetsClass);
      assetsClassEntityList.refresh();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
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
    totalInvoices.value = 0;
    formRulesEntities.value = [];
    getRulesList(searchController.text);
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

  double checkWrapHeight(bool isAdding) {
    if (wrapKey.currentContext == null) return 32.0;
    final RenderBox renderBox =
        wrapKey.currentContext?.findRenderObject() as RenderBox;
    final double wrapHeight = renderBox.size.height;
    if (isAdding) {
      wrapHeight + 32.0;
    } else {
      wrapHeight - 32.0;
    }
    return wrapHeight;
  }

  List<AllInvoiceEntity> dummyInvoices = [
    AllInvoiceEntity(
      invoiceId: 'INV001',
      tenantId: 'TEN001',
      userId: 1,
      invoiceNumber: 'INV001',
      customerId: 'CUST001',
      customerName: 'John Doe',
      customerOrderNumber: '123123123',
      siteId: 'SITE001',
      siteName: 'Main Office',
      invoiceTo: 'Billing Department',
      accountNumber: '1234 5678 1234',
      deliveryLocation: 'Warehouse A',
      description: 'Office supplies',
      dateRaised: DateTime.now(),
      raisedBy: 'Admin',
      invoiceHeader: 'Invoice for supplies',
      terms: 'Net 30',
      notes: 'Please deliver before the end of the month',
      totalExcludeVAT: 1000.0,
      subtotal: 950.0,
      discountAmount: 50.0,
      vatAmount: 200.0,
      addressName: 'John Doe',
      address1: '123 Main St',
      address2: 'Suite 200',
      address3: null,
      address4: null,
      postcode: '12345',
      customerAddress1: '456 Customer Rd',
      customerAddress2: 'Apt 4B',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '54321',
      siteAddress1: '789 Site Blvd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '98765',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE001',
          id: 1,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Paper reams',
          qty: 10,
          costPerUnit: 50,
          sellPerUnit: 60,
          discountAmount: 20,
          vatRate: 5,
          total: 600,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE002',
          id: 2,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Pens',
          qty: 5,
          costPerUnit: 20,
          sellPerUnit: 25,
          discountAmount: 5,
          vatRate: 5,
          total: 125,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
      ],
      customerAddress: '456 Customer Rd, Apt 4B, 54321',
      siteAddress: '789 Site Blvd, 98765',
      invoiceAddress: '123 Main St, Suite 200, 12345',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV002',
      tenantId: 'TEN002',
      userId: 2,
      invoiceNumber: 'INV002',
      customerId: 'CUST002',
      customerName: 'Jane Smith',
      customerOrderNumber: '456456456',
      siteId: 'SITE002',
      siteName: 'Warehouse B',
      invoiceTo: 'Shipping Department',
      accountNumber: '5678 1234 5678',
      deliveryLocation: 'Site B',
      description: 'Hardware materials',
      dateRaised: DateTime.now().subtract(Duration(days: 5)),
      raisedBy: 'Manager',
      invoiceHeader: 'Invoice for hardware',
      terms: 'Net 15',
      notes: 'Urgent delivery requested',
      totalExcludeVAT: 2000.0,
      subtotal: 1800.0,
      discountAmount: 200.0,
      vatAmount: 400.0,
      addressName: 'Jane Smith',
      address1: '789 Second St',
      address2: 'Unit 5',
      address3: null,
      address4: null,
      postcode: '23456',
      customerAddress1: '321 Customer Ave',
      customerAddress2: 'Unit 2A',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '65432',
      siteAddress1: '111 Site Rd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '87654',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE003',
          id: 3,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Hammer',
          qty: 20,
          costPerUnit: 30,
          sellPerUnit: 40,
          discountAmount: 100,
          vatRate: 8,
          total: 800,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE004',
          id: 4,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Nails',
          qty: 50,
          costPerUnit: 5,
          sellPerUnit: 8,
          discountAmount: 10,
          vatRate: 8,
          total: 400,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
      ],
      customerAddress: '321 Customer Ave, Unit 2A, 65432',
      siteAddress: '111 Site Rd, 87654',
      invoiceAddress: '789 Second St, Unit 5, 23456',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV001',
      tenantId: 'TEN001',
      userId: 1,
      invoiceNumber: 'INV001',
      customerId: 'CUST001',
      customerName: 'John Doe',
      customerOrderNumber: '123123123',
      siteId: 'SITE001',
      siteName: 'Main Office',
      invoiceTo: 'Billing Department',
      accountNumber: '1234 5678 1234',
      deliveryLocation: 'Warehouse A',
      description: 'Office supplies',
      dateRaised: DateTime.now(),
      raisedBy: 'Admin',
      invoiceHeader: 'Invoice for supplies',
      terms: 'Net 30',
      notes: 'Please deliver before the end of the month',
      totalExcludeVAT: 1000.0,
      subtotal: 950.0,
      discountAmount: 50.0,
      vatAmount: 200.0,
      addressName: 'John Doe',
      address1: '123 Main St',
      address2: 'Suite 200',
      address3: null,
      address4: null,
      postcode: '12345',
      customerAddress1: '456 Customer Rd',
      customerAddress2: 'Apt 4B',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '54321',
      siteAddress1: '789 Site Blvd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '98765',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE001',
          id: 1,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Paper reams',
          qty: 10,
          costPerUnit: 50,
          sellPerUnit: 60,
          discountAmount: 20,
          vatRate: 5,
          total: 600,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE002',
          id: 2,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Pens',
          qty: 5,
          costPerUnit: 20,
          sellPerUnit: 25,
          discountAmount: 5,
          vatRate: 5,
          total: 125,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
      ],
      customerAddress: '456 Customer Rd, Apt 4B, 54321',
      siteAddress: '789 Site Blvd, 98765',
      invoiceAddress: '123 Main St, Suite 200, 12345',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV002',
      tenantId: 'TEN002',
      userId: 2,
      invoiceNumber: 'INV002',
      customerId: 'CUST002',
      customerName: 'Jane Smith',
      customerOrderNumber: '456456456',
      siteId: 'SITE002',
      siteName: 'Warehouse B',
      invoiceTo: 'Shipping Department',
      accountNumber: '5678 1234 5678',
      deliveryLocation: 'Site B',
      description: 'Hardware materials',
      dateRaised: DateTime.now().subtract(Duration(days: 5)),
      raisedBy: 'Manager',
      invoiceHeader: 'Invoice for hardware',
      terms: 'Net 15',
      notes: 'Urgent delivery requested',
      totalExcludeVAT: 2000.0,
      subtotal: 1800.0,
      discountAmount: 200.0,
      vatAmount: 400.0,
      addressName: 'Jane Smith',
      address1: '789 Second St',
      address2: 'Unit 5',
      address3: null,
      address4: null,
      postcode: '23456',
      customerAddress1: '321 Customer Ave',
      customerAddress2: 'Unit 2A',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '65432',
      siteAddress1: '111 Site Rd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '87654',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE003',
          id: 3,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Hammer',
          qty: 20,
          costPerUnit: 30,
          sellPerUnit: 40,
          discountAmount: 100,
          vatRate: 8,
          total: 800,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE004',
          id: 4,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Nails',
          qty: 50,
          costPerUnit: 5,
          sellPerUnit: 8,
          discountAmount: 10,
          vatRate: 8,
          total: 400,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
      ],
      customerAddress: '321 Customer Ave, Unit 2A, 65432',
      siteAddress: '111 Site Rd, 87654',
      invoiceAddress: '789 Second St, Unit 5, 23456',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV001',
      tenantId: 'TEN001',
      userId: 1,
      invoiceNumber: 'INV001',
      customerId: 'CUST001',
      customerName: 'John Doe',
      customerOrderNumber: '123123123',
      siteId: 'SITE001',
      siteName: 'Main Office',
      invoiceTo: 'Billing Department',
      accountNumber: '1234 5678 1234',
      deliveryLocation: 'Warehouse A',
      description: 'Office supplies',
      dateRaised: DateTime.now(),
      raisedBy: 'Admin',
      invoiceHeader: 'Invoice for supplies',
      terms: 'Net 30',
      notes: 'Please deliver before the end of the month',
      totalExcludeVAT: 1000.0,
      subtotal: 950.0,
      discountAmount: 50.0,
      vatAmount: 200.0,
      addressName: 'John Doe',
      address1: '123 Main St',
      address2: 'Suite 200',
      address3: null,
      address4: null,
      postcode: '12345',
      customerAddress1: '456 Customer Rd',
      customerAddress2: 'Apt 4B',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '54321',
      siteAddress1: '789 Site Blvd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '98765',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE001',
          id: 1,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Paper reams',
          qty: 10,
          costPerUnit: 50,
          sellPerUnit: 60,
          discountAmount: 20,
          vatRate: 5,
          total: 600,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE002',
          id: 2,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Pens',
          qty: 5,
          costPerUnit: 20,
          sellPerUnit: 25,
          discountAmount: 5,
          vatRate: 5,
          total: 125,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
      ],
      customerAddress: '456 Customer Rd, Apt 4B, 54321',
      siteAddress: '789 Site Blvd, 98765',
      invoiceAddress: '123 Main St, Suite 200, 12345',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV002',
      tenantId: 'TEN002',
      userId: 2,
      invoiceNumber: 'INV002',
      customerId: 'CUST002',
      customerName: 'Jane Smith',
      customerOrderNumber: '456456456',
      siteId: 'SITE002',
      siteName: 'Warehouse B',
      invoiceTo: 'Shipping Department',
      accountNumber: '5678 1234 5678',
      deliveryLocation: 'Site B',
      description: 'Hardware materials',
      dateRaised: DateTime.now().subtract(Duration(days: 5)),
      raisedBy: 'Manager',
      invoiceHeader: 'Invoice for hardware',
      terms: 'Net 15',
      notes: 'Urgent delivery requested',
      totalExcludeVAT: 2000.0,
      subtotal: 1800.0,
      discountAmount: 200.0,
      vatAmount: 400.0,
      addressName: 'Jane Smith',
      address1: '789 Second St',
      address2: 'Unit 5',
      address3: null,
      address4: null,
      postcode: '23456',
      customerAddress1: '321 Customer Ave',
      customerAddress2: 'Unit 2A',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '65432',
      siteAddress1: '111 Site Rd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '87654',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE003',
          id: 3,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Hammer',
          qty: 20,
          costPerUnit: 30,
          sellPerUnit: 40,
          discountAmount: 100,
          vatRate: 8,
          total: 800,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE004',
          id: 4,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Nails',
          qty: 50,
          costPerUnit: 5,
          sellPerUnit: 8,
          discountAmount: 10,
          vatRate: 8,
          total: 400,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
      ],
      customerAddress: '321 Customer Ave, Unit 2A, 65432',
      siteAddress: '111 Site Rd, 87654',
      invoiceAddress: '789 Second St, Unit 5, 23456',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV001',
      tenantId: 'TEN001',
      userId: 1,
      invoiceNumber: 'INV001',
      customerId: 'CUST001',
      customerName: 'John Doe',
      customerOrderNumber: '123123123',
      siteId: 'SITE001',
      siteName: 'Main Office',
      invoiceTo: 'Billing Department',
      accountNumber: '1234 5678 1234',
      deliveryLocation: 'Warehouse A',
      description: 'Office supplies',
      dateRaised: DateTime.now(),
      raisedBy: 'Admin',
      invoiceHeader: 'Invoice for supplies',
      terms: 'Net 30',
      notes: 'Please deliver before the end of the month',
      totalExcludeVAT: 1000.0,
      subtotal: 950.0,
      discountAmount: 50.0,
      vatAmount: 200.0,
      addressName: 'John Doe',
      address1: '123 Main St',
      address2: 'Suite 200',
      address3: null,
      address4: null,
      postcode: '12345',
      customerAddress1: '456 Customer Rd',
      customerAddress2: 'Apt 4B',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '54321',
      siteAddress1: '789 Site Blvd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '98765',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE001',
          id: 1,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Paper reams',
          qty: 10,
          costPerUnit: 50,
          sellPerUnit: 60,
          discountAmount: 20,
          vatRate: 5,
          total: 600,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE002',
          id: 2,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Pens',
          qty: 5,
          costPerUnit: 20,
          sellPerUnit: 25,
          discountAmount: 5,
          vatRate: 5,
          total: 125,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
      ],
      customerAddress: '456 Customer Rd, Apt 4B, 54321',
      siteAddress: '789 Site Blvd, 98765',
      invoiceAddress: '123 Main St, Suite 200, 12345',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV002',
      tenantId: 'TEN002',
      userId: 2,
      invoiceNumber: 'INV002',
      customerId: 'CUST002',
      customerName: 'Jane Smith',
      customerOrderNumber: '456456456',
      siteId: 'SITE002',
      siteName: 'Warehouse B',
      invoiceTo: 'Shipping Department',
      accountNumber: '5678 1234 5678',
      deliveryLocation: 'Site B',
      description: 'Hardware materials',
      dateRaised: DateTime.now().subtract(Duration(days: 5)),
      raisedBy: 'Manager',
      invoiceHeader: 'Invoice for hardware',
      terms: 'Net 15',
      notes: 'Urgent delivery requested',
      totalExcludeVAT: 2000.0,
      subtotal: 1800.0,
      discountAmount: 200.0,
      vatAmount: 400.0,
      addressName: 'Jane Smith',
      address1: '789 Second St',
      address2: 'Unit 5',
      address3: null,
      address4: null,
      postcode: '23456',
      customerAddress1: '321 Customer Ave',
      customerAddress2: 'Unit 2A',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '65432',
      siteAddress1: '111 Site Rd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '87654',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE003',
          id: 3,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Hammer',
          qty: 20,
          costPerUnit: 30,
          sellPerUnit: 40,
          discountAmount: 100,
          vatRate: 8,
          total: 800,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE004',
          id: 4,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Nails',
          qty: 50,
          costPerUnit: 5,
          sellPerUnit: 8,
          discountAmount: 10,
          vatRate: 8,
          total: 400,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
      ],
      customerAddress: '321 Customer Ave, Unit 2A, 65432',
      siteAddress: '111 Site Rd, 87654',
      invoiceAddress: '789 Second St, Unit 5, 23456',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV001',
      tenantId: 'TEN001',
      userId: 1,
      invoiceNumber: 'INV001',
      customerId: 'CUST001',
      customerName: 'John Doe',
      customerOrderNumber: '123123123',
      siteId: 'SITE001',
      siteName: 'Main Office',
      invoiceTo: 'Billing Department',
      accountNumber: '1234 5678 1234',
      deliveryLocation: 'Warehouse A',
      description: 'Office supplies',
      dateRaised: DateTime.now(),
      raisedBy: 'Admin',
      invoiceHeader: 'Invoice for supplies',
      terms: 'Net 30',
      notes: 'Please deliver before the end of the month',
      totalExcludeVAT: 1000.0,
      subtotal: 950.0,
      discountAmount: 50.0,
      vatAmount: 200.0,
      addressName: 'John Doe',
      address1: '123 Main St',
      address2: 'Suite 200',
      address3: null,
      address4: null,
      postcode: '12345',
      customerAddress1: '456 Customer Rd',
      customerAddress2: 'Apt 4B',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '54321',
      siteAddress1: '789 Site Blvd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '98765',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE001',
          id: 1,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Paper reams',
          qty: 10,
          costPerUnit: 50,
          sellPerUnit: 60,
          discountAmount: 20,
          vatRate: 5,
          total: 600,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE002',
          id: 2,
          tenantId: 'TEN001',
          userId: 1,
          description: 'Pens',
          qty: 5,
          costPerUnit: 20,
          sellPerUnit: 25,
          discountAmount: 5,
          vatRate: 5,
          total: 125,
          invoiceId: 'INV001',
          deleted: false,
          taxCodeId: 'TAX01',
          taxCodeDescription: 'Standard Tax',
          nominalCodeId: 'NC001',
          nominalCode: '4001',
          nominalCodeDescription: 'Office Supplies',
        ),
      ],
      customerAddress: '456 Customer Rd, Apt 4B, 54321',
      siteAddress: '789 Site Blvd, 98765',
      invoiceAddress: '123 Main St, Suite 200, 12345',
    ),
    AllInvoiceEntity(
      invoiceId: 'INV002',
      tenantId: 'TEN002',
      userId: 2,
      invoiceNumber: 'INV002',
      customerId: 'CUST002',
      customerName: 'Jane Smith',
      customerOrderNumber: '456456456',
      siteId: 'SITE002',
      siteName: 'Warehouse B',
      invoiceTo: 'Shipping Department',
      accountNumber: '5678 1234 5678',
      deliveryLocation: 'Site B',
      description: 'Hardware materials',
      dateRaised: DateTime.now().subtract(Duration(days: 5)),
      raisedBy: 'Manager',
      invoiceHeader: 'Invoice for hardware',
      terms: 'Net 15',
      notes: 'Urgent delivery requested',
      totalExcludeVAT: 2000.0,
      subtotal: 1800.0,
      discountAmount: 200.0,
      vatAmount: 400.0,
      addressName: 'Jane Smith',
      address1: '789 Second St',
      address2: 'Unit 5',
      address3: null,
      address4: null,
      postcode: '23456',
      customerAddress1: '321 Customer Ave',
      customerAddress2: 'Unit 2A',
      customerAddress3: null,
      customerAddress4: null,
      customerPostcode: '65432',
      siteAddress1: '111 Site Rd',
      siteAddress2: null,
      siteAddress3: null,
      siteAddress4: null,
      sitePostcode: '87654',
      lines: [
        InvoiceLinesEntity(
          invoiceLineId: 'LINE003',
          id: 3,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Hammer',
          qty: 20,
          costPerUnit: 30,
          sellPerUnit: 40,
          discountAmount: 100,
          vatRate: 8,
          total: 800,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
        InvoiceLinesEntity(
          invoiceLineId: 'LINE004',
          id: 4,
          tenantId: 'TEN002',
          userId: 2,
          description: 'Nails',
          qty: 50,
          costPerUnit: 5,
          sellPerUnit: 8,
          discountAmount: 10,
          vatRate: 8,
          total: 400,
          invoiceId: 'INV002',
          deleted: false,
          taxCodeId: 'TAX02',
          taxCodeDescription: 'Reduced Tax',
          nominalCodeId: 'NC002',
          nominalCode: '5002',
          nominalCodeDescription: 'Hardware Materials',
        ),
      ],
      customerAddress: '321 Customer Ave, Unit 2A, 65432',
      siteAddress: '111 Site Rd, 87654',
      invoiceAddress: '789 Second St, Unit 5, 23456',
    ),
  ];

  Future<void> onCustomerItemChanged(CustomerEntity item) async {
    final index = customersEntityList.indexWhere((it) => it.id == item.id);
    if (index != -1) {
      customersEntityList[index].isSelected = !item.isSelected;

      if (customersEntityList[index].isSelected) {
        selectedCustomers.add(customersEntityList[index]); // Add to selected
      } else {
        selectedCustomers
            .removeWhere((it) => it.id == item.id); // Remove from selected
      }
      customersEntityList.refresh();
      selectedCustomers.refresh();
      checkWrapHeight(false);
    }
  }

  Future<void> onSiteItemChanged(CustomerEntity item) async {
    final index = siteEntityList.indexWhere((it) => it.id == item.id);
    if (index != -1) {
      siteEntityList[index].isSelected = !item.isSelected;

      if (siteEntityList[index].isSelected) {
        selectedSites.add(siteEntityList[index]); // Add to selected
      } else {
        selectedSites
            .removeWhere((it) => it.id == item.id); // Remove from selected
      }
      siteEntityList.refresh();
      selectedSites.refresh();
      checkWrapHeight(false);
    }
  }

  Future<void> onJobTypeItemChanged(CustomerEntity item) async {
    final index = jobTypeEntityList.indexWhere((it) => it.id == item.id);
    if (index != -1) {
      jobTypeEntityList[index].isSelected = !item.isSelected;

      if (jobTypeEntityList[index].isSelected) {
        selectedJobType.add(jobTypeEntityList[index]); // Add to selected
      } else {
        selectedJobType
            .removeWhere((it) => it.id == item.id); // Remove from selected
      }
      jobTypeEntityList.refresh();
      selectedJobType.refresh();
      checkWrapHeight(false);
    }
  }

  Future<void> onJobTradeItemChanged(CustomerEntity item) async {
    final index =
        jobTradeEntityList.indexWhere((it) => it.uniqueId == item.uniqueId);
    if (index != -1) {
      jobTradeEntityList[index].isSelected = !item.isSelected;

      if (jobTradeEntityList[index].isSelected) {
        selectedJobTrade.add(jobTradeEntityList[index]); // Add to selected
      } else {
        selectedJobTrade.removeWhere(
            (it) => it.uniqueId == item.uniqueId); // Remove from selected
      }
      jobTradeEntityList.refresh();
      selectedJobTrade.refresh();
      checkWrapHeight(false);
    }
  }

  Future<void> onAssetsClassItemChanged(CustomerEntity item) async {
    final index = assetsClassEntityList.indexWhere((it) => it.id == item.id);
    if (index != -1) {
      assetsClassEntityList[index].isSelected = !item.isSelected;

      if (assetsClassEntityList[index].isSelected) {
        selectedAssetsClass
            .add(assetsClassEntityList[index]); // Add to selected
      } else {
        selectedAssetsClass
            .removeWhere((it) => it.id == item.id); // Remove from selected
      }
      assetsClassEntityList.refresh();
      selectedAssetsClass.refresh();
      checkWrapHeight(false);
    }
  }

  @override
  void onClose() {
    fromDateController.dispose();
    toDateController.dispose();
    super.onClose();
  }
}
