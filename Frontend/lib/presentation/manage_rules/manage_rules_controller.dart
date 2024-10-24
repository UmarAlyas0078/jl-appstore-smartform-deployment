import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';
import 'package:smart_form_deployment/domain/usecase/get_assets_class_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_customers_use_case.dart';

import '../../app/config/app_constant.dart';
import '../../data/api/request/find_all_form_rules_request.dart';
import '../../di/config_module.dart';
import '../../domain/usecase/get_form_rules_use_case.dart';
import '../../domain/usecase/get_job_trade_use_case.dart';
import '../../domain/usecase/get_job_type_use_case.dart';
import '../../domain/usecase/get_sites_use_case.dart';
import '../widgets/common/loading_indicator.dart';
import '../widgets/common/snack_bar.dart';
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
  final searchController = TextEditingController();
  final scrollController = ScrollController();
  final ScrollController scrollControllerCustomer = ScrollController();

  var currentPage = PageConstants.defaultPageNumber.obs;
  var rowsPerPage = PageConstants.defaultPageSize.obs;

  FocusNode tagsFocusNode = FocusNode();

  var totalInvoices = RxInt(0);

  var formRulesFilterRequest = Rxn<FindAllFormRulesRequest>();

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
      name: 'Asset Class',
      key: ConstantsAllSaleColumnKey.assets,
      isChecked: true,
    ),
  ].obs;
  OverlayEntry? overlayEntry;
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

  void resetColumns() {
    columnsVisibility.assignAll(List.from(_originalColumnsVisibility));
    for (var column in columnsVisibility) {
      column.isChecked.value = true;
    }
  }

  void clearSearchTerm() {
    searchController.clear();
  }

  Future<void> getRulesList(String searchFilter,
      {bool showLoader = true}) async {
    try {
      if (showLoader) {
        showLoadingIndicator();
      }
      final result = await formRulesUseCase.execute(
        GetFormRulesUseCaseParams(
          request: FindAllFormRulesRequest(
            searchTerm: searchFilter,
            pageNumber: currentPage.value,
            pageSize: rowsPerPage.value,
            customerId: selectedCustomers.map((e) => e.id).toList(),
            siteId: selectedSites.map((e) => e.id).toList(),
            jobTypeId: selectedJobType.map((e) => e.id).toList(),
            tradeId: selectedJobTrade.map((e) => e.uniqueId).toList(),
            assetClassId: selectedAssetsClass.map((e) => e.id).toList(),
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

  Future<void> findAllFormRules() async {
    totalInvoices.value = 0;
    formRulesEntities.value = [];
    getRulesList(searchController.text);
  }

  Future<void> onSubmitSearch({required String searchTerm}) async {
    /// Reset page
    currentPage.value = 1;

    /// Clear search term if search with empty value
    if (searchTerm.isEmpty) {
      clearSearchTerm();
    }
    findAllFormRules();
  }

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

  Future<void> resetFilter() async {
    selectedCustomers.clear();
    selectedSites.clear();
    selectedJobType.clear();
    selectedJobTrade.clear();
    selectedAssetsClass.clear();
    clearSearchTerm();
    onInit();
  }

  @override
  void onClose() {
    searchController.dispose();
    tagsTypeTextEditingController.dispose();
    scrollControllerCustomer.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    _originalColumnsVisibility = List.from(columnsVisibility);
    getRulesList('', showLoader: false);
    getCustomers('');
    getSites('');
    getJobType('');
    getJobTrade('');
    getAssetsClass('');
  }
}
