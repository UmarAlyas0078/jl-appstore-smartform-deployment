import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';
import 'package:smart_form_deployment/domain/usecase/get_assets_class_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_customers_use_case.dart';

import '../../app/config/app_constant.dart';
import '../../data/api/request/find_all_form_rules_request.dart';
import '../../di/config_module.dart';
import '../../domain/usecase/delete_form_rule_use_case.dart';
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
    required this.deleteFormRuleUseCase,
  });

  final GetCustomersUseCase customersUseCase;
  final GetSitesUseCase sitesUseCase;
  final GetJobTypeUseCase jobTypeUseCase;
  final GetJobTradeUseCase tradeUseCase;
  final GetAssetsClassUseCase assetsClassUseCase;
  final GetFormRulesUseCase formRulesUseCase;
  final DeleteFormRuleUseCase deleteFormRuleUseCase;

  ///------------- Data Lists -------------
  var customersEntityList = RxList<CustomerEntity>();
  var selectedCustomers = RxList<CustomerEntity>();

  var siteEntityList = RxList<CustomerEntity>();
  var selectedSites = RxList<CustomerEntity>();

  var jobTypeEntityList = RxList<CustomerEntity>();
  var selectedJobType = RxList<CustomerEntity>();

  var jobTradeEntityList = RxList<CustomerEntity>();
  var selectedJobTrade = RxList<CustomerEntity>();

  var assetsClassEntityList = RxList<CustomerEntity>();
  var selectedAssetsClass = RxList<CustomerEntity>();

  var formRulesEntities = RxList<FormRulesEntity>();

  ///------------- Controllers -------------
  final TextEditingController searchController = TextEditingController();
  final TextEditingController customerTextEditingController =
      TextEditingController();
  final TextEditingController siteTextEditingController =
      TextEditingController();
  final TextEditingController jobTypeTextEditingController =
      TextEditingController();
  final TextEditingController tradeTextEditingController =
      TextEditingController();
  final TextEditingController assetsClassTextEditingController =
      TextEditingController();

  /// Scroll Controllers
  final ScrollController scrollController = ScrollController();
  final ScrollController scrollControllerCustomer = ScrollController();

  /// ------------------- Pagination & Requests -------------------

  var currentPage = PageConstants.defaultPageNumber.obs;
  var rowsPerPage = PageConstants.defaultPageSize.obs;

  ///------------- Focus Nodes -------------
  FocusNode tagsFocusNode = FocusNode();

  /// ------------------- Loading States -------------------
  RxBool customersIsLoading = RxBool(false);
  RxBool sitesIsLoading = RxBool(false);
  RxBool jobTypeIsLoading = RxBool(false);
  RxBool tradeIsLoading = RxBool(false);
  RxBool assetsClassIsLoading = RxBool(false);

  var totalInvoices = RxInt(0);
  var formRulesFilterRequest = Rxn<FindAllFormRulesRequest>();

  /// ------------------- UI / Columns / Keys -------------------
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

  /// Global Keys for UI Widgets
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

  /// ------------------- Debounce & Overlay -------------------
  Timer? _debounce;
  OverlayEntry? overlayEntry;

  void resetColumns() {
    columnsVisibility.assignAll(List.from(_originalColumnsVisibility));
    for (var column in columnsVisibility) {
      column.isChecked.value = true;
    }
  }

  void clearSearchTerm() {
    searchController.clear();
    customerTextEditingController.clear();
    siteTextEditingController.clear();
    jobTypeTextEditingController.clear();
    tradeTextEditingController.clear();
    assetsClassTextEditingController.clear();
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
      totalInvoices.value = result.totalItems ?? 0;
      formRulesEntities.value = result.formRulesEntity ?? List.empty();
      hideLoadingIndicator();
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> onCustomerSearchChanged(String value) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      getCustomers(value);
    });
  }

  Future<void> getCustomers(String searchFilter,
      {bool showLoader = true}) async {
    try {
      customersIsLoading.value = showLoader;
      final result = await customersUseCase.execute(
        GetCustomersUseCaseParams(searchItem: searchFilter, siteId: ''),
      );

      // Update customersEntityList by combining unique customers from result and selectedCustomers
      final updateCustomersEntityList = result.map((customer) {
        final isSelected =
            selectedCustomers.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      // Add only those selectedCustomers which are not already in updatedList
      final uniqueSelectedCustomers = selectedCustomers
          .where((selected) => !updateCustomersEntityList
              .any((customer) => customer.id == selected.id))
          .toList();

      // Combine updated list with unique selected customers
      customersEntityList.value = [
        ...updateCustomersEntityList,
        ...uniqueSelectedCustomers
      ];
      customersEntityList.refresh();
      customersIsLoading.value = false;
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> onSitesSearchChanged(String value) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      getSites(value);
    });
  }

  Future<void> getSites(String searchFilter, {bool showLoader = true}) async {
    try {
      sitesIsLoading.value = showLoader;
      final result = await sitesUseCase.execute(
        GetSitesUseCaseParams(searchItem: searchFilter, customerId: ''),
      );

      // Update sitesEntityList by combining unique customers from result and selectedCustomers
      final updatedSitesEntityList = result.map((customer) {
        final isSelected =
            selectedSites.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      // Add only those selectedSites which are not already in updatedList
      final uniqueSelectedSites = selectedSites
          .where((selected) => !updatedSitesEntityList
              .any((customer) => customer.id == selected.id))
          .toList();

      // Combine updated list with unique selected sites
      siteEntityList.value = [
        ...updatedSitesEntityList,
        ...uniqueSelectedSites
      ];
      siteEntityList.refresh();
      sitesIsLoading.value = false;
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> onJobTypeSearchChanged(String value) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      getJobType(value);
    });
  }

  Future<void> getJobType(String searchFilter, {bool showLoader = true}) async {
    try {
      jobTypeIsLoading.value = showLoader;
      final result = await jobTypeUseCase.execute(
        GetJobTypeUseCaseParams(searchItem: searchFilter),
      );
      // Update jobTypeEntityList by combining unique jobType from result and selectedJobType
      final updatedJobTypeEntityList = result.map((customer) {
        final isSelected =
            selectedJobType.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      final uniqueSelectedJobType = selectedJobType
          .where((selected) => !updatedJobTypeEntityList
              .any((customer) => customer.id == selected.id))
          .toList();

      jobTypeEntityList.value = [
        ...updatedJobTypeEntityList,
        ...uniqueSelectedJobType
      ];
      jobTypeEntityList.refresh();
      jobTypeIsLoading.value = false;
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> onJobTradeSearchChanged(String value) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      getJobTrade(value);
    });
  }

  Future<void> getJobTrade(String searchFilter,
      {bool showLoader = true}) async {
    try {
      tradeIsLoading.value = showLoader;
      final result = await tradeUseCase.execute(
        GetJobTradeUseCaseParams(searchItem: searchFilter),
      );

      final updatedJobTradeEntityList = result.map((customer) {
        final isSelected = selectedJobTrade
            .any((selected) => selected.uniqueId == customer.uniqueId);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      final uniqueSelectedJobTrade = selectedJobTrade
          .where((selected) => !updatedJobTradeEntityList
              .any((item) => item.uniqueId == selected.uniqueId))
          .toList();

      jobTradeEntityList.value = [
        ...updatedJobTradeEntityList,
        ...uniqueSelectedJobTrade
      ];
      jobTradeEntityList.refresh();
      tradeIsLoading.value = false;
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  Future<void> onAssetsClassSearchChanged(String value) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 700), () {
      getAssetsClass(value);
    });
  }

  Future<void> getAssetsClass(String searchFilter,
      {bool showLoader = true}) async {
    try {
      assetsClassIsLoading.value = showLoader;
      final result = await assetsClassUseCase.execute(
        GetAssetsClassUseCaseParams(searchItem: searchFilter),
      );

      final updatedAssetsClassEntityList = result.map((customer) {
        final isSelected =
            selectedAssetsClass.any((selected) => selected.id == customer.id);
        return customer.copyWith(isSelected: isSelected);
      }).toList();

      final updatedUniqueSelectedAssetsClass = selectedAssetsClass
          .where((selected) => !updatedAssetsClassEntityList
              .any((item) => item.id == selected.id))
          .toList();

      assetsClassEntityList.value = [
        ...updatedAssetsClassEntityList,
        ...updatedUniqueSelectedAssetsClass
      ]; // Combine updated list with unique selected assetsClassEntityList
      assetsClassEntityList.refresh();
      assetsClassIsLoading.value = false;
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
    if (selectedCustomers.isNotEmpty ||
        selectedSites.isNotEmpty ||
        selectedJobType.isNotEmpty ||
        selectedJobTrade.isNotEmpty ||
        selectedAssetsClass.isNotEmpty ||
        searchController.text.isNotEmpty) {
      selectedCustomers.clear();
      selectedSites.clear();
      selectedJobType.clear();
      selectedJobTrade.clear();
      selectedAssetsClass.clear();
      clearSearchTerm();
      onInit();
    }
  }

  Future<void> deleteFromRule(FormRulesEntity item) async {
    try {
      showLoadingIndicator();
      final result = await deleteFormRuleUseCase.execute(
        DeleteFormRuleUseCaseParams(
          id: item.id ?? 0,
        ),
      );
      if (result.isDeleted) {
        getRulesList('', showLoader: false);
        showSnackBar(description: 'Form rule deleted successfully');
      } else {
        showSnackBar(description: result.errorMessage);
      }
    } on String catch (error) {
      hideLoadingIndicator();
      showSnackBar(description: error);
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    customerTextEditingController.dispose();
    scrollControllerCustomer.dispose();
    siteTextEditingController.dispose();
    jobTypeTextEditingController.dispose();
    tradeTextEditingController.dispose();
    assetsClassTextEditingController.dispose();
    super.onClose();
  }

  void initData(){
    _originalColumnsVisibility = List.from(columnsVisibility);
    getRulesList('', showLoader: true);
    getCustomers('', showLoader: false);
    getSites('', showLoader: false);
    getJobType('', showLoader: false);
    getJobTrade('', showLoader: false);
    getAssetsClass('', showLoader: false);
  }
}
