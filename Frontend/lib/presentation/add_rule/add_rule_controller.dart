import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/data/api/request/company_form_request.dart';
import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/domain/entity/asset_class_entity.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart'
    as form_rules;
import 'package:smart_form_deployment/domain/entity/job_type_entity.dart';
import 'package:smart_form_deployment/domain/entity/site_entity.dart';
import 'package:smart_form_deployment/domain/entity/trade_entity.dart';
import 'package:smart_form_deployment/domain/usecase/add_rule_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/get_customer_by_customer_id.dart';
import 'package:smart_form_deployment/domain/usecase/search_asset_class_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_customer_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_job_types_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_site_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_trade_use_case.dart';
import 'package:smart_form_deployment/presentation/custom_widget/radio_group_select.dart';
import 'package:smart_form_deployment/presentation/model/drop_down_item.dart';
import 'package:smart_form_deployment/presentation/widgets/common/loading_indicator.dart';

import '../../app/config/app_enum.dart';
import '../../di/client_module.dart';
import '../../domain/entity/company_form_entity.dart';
import '../custom_widget/overlay_manager.dart';
import '../widgets/indicator/loading_indicator_widget.dart';

class AddRuleController extends GetxController with ClientModule {
  AddRuleController({
    required this.searchAssetClassUseCase,
    required this.searchCustomerUseCase,
    required this.searchSiteUseCase,
    required this.searchTradeUseCase,
    required this.searchJobTypesUseCase,
    required this.addRuleUseCase,
    this.onRuleAdded,
    required this.getCustomerByCustomerIdUseCase,
  });

  final SearchAssetClassUseCase searchAssetClassUseCase;
  final SearchCustomerUseCase searchCustomerUseCase;
  final SearchSiteUseCase searchSiteUseCase;
  final SearchTradeUseCase searchTradeUseCase;
  final SearchJobTypesUseCase searchJobTypesUseCase;
  final AddRuleUseCase addRuleUseCase;
  final GetCustomerByCustomerIdUseCase getCustomerByCustomerIdUseCase;
  final Function(form_rules.FormRulesEntity)? onRuleAdded;

  final isAssetVisible = false.obs;
  final TextEditingController editRuleNameController = TextEditingController();
  var editRuleName = ''.obs;

  final isAssetClassEmpty = false.obs;
  bool isTradeOpen = false;

  final isRuleNameError = false.obs;
  final errorMessage = ''.obs;

  final selectedCustomerName = ''.obs;
  var selectedCustomerId = '';

  final selectedSiteName = ''.obs;
  var selectedSiteId = '';

  RxBool isDropdownCustomerOpen = false.obs;
  RxBool isDropDownSiteOpen = false.obs;

  final isEnableAddButton = false.obs;

  final TextEditingController editTradeController = TextEditingController();

  /// form
  var formList = RxList<CompanyFormEntity>();

  final RxList<DropDownItem<TradeEntity>> _dropDownListTrades =
      <DropDownItem<TradeEntity>>[].obs;

  final RxList<DropDownItem<JobTypeEntity>> _dropDownJobTypesList =
      <DropDownItem<JobTypeEntity>>[].obs;

  final RxList<DropDownItem<AssetClassEntity>> _dropDownListAssetClass =
      <DropDownItem<AssetClassEntity>>[].obs;

  final RxList<DropDownItem<CustomerEntity>> _dropdownListCustomer =
      <DropDownItem<CustomerEntity>>[].obs;

  final RxList<DropDownItem<SiteEntity>> _dropDownListForSite =
      <DropDownItem<SiteEntity>>[].obs;

  var selectedTradeIDs = <String>{}.obs; // Observable set for trade IDs
  var selectedJobTypeIDs = <String>{}.obs; // Observable set for job type IDs
  var selectedAssetClassIDs =
      <String>{}.obs; // Observable set for asset class IDs

  RxList<DropDownItem> getDropdownList(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      return _dropDownListTrades;
    } else if (fieldKey == FieldKey.jobType) {
      return _dropDownJobTypesList;
    } else if (fieldKey == FieldKey.asset) {
      return _dropDownListAssetClass;
    } else if (fieldKey == FieldKey.customer) {
      return _dropdownListCustomer;
    } else {
      return _dropDownListForSite;
    }
  }

  Future<void> loadItems() async {
    _showLoadingIndicator();
    await getTradesList("");
    await getJobTypesList("");
    await getCustomerList("");
    await getSites("");
    await getAssetClasList("");
    hideLoadingIndicator();
  }

  RxList<DropDownItem> selectedTradeTags = <DropDownItem>[].obs;
  TextEditingController searchTradeController = TextEditingController();
  RxBool isDropdownTradeOpen = false.obs;

  RxList<DropDownItem> selectedJobTypeTags = <DropDownItem>[].obs;
  TextEditingController searchJobTypeController = TextEditingController();
  RxBool isDropdownJobTypeOpen = false.obs;

  RxList<DropDownItem> selectedAssetClassTags = <DropDownItem>[].obs;
  TextEditingController searchAssetClassController = TextEditingController();
  RxBool isAssetDropDownOpen = false.obs;

  void onAddForm(List<CompanyFormEntity> forms) {
    formList.addAll(
        forms.where((form) =>
        !formList.any((element) => element.uniqueId == form.uniqueId))
    );
  }

  void setSelectedAssets({required selected, required CompanyFormEntity form}) {
    final index = _returnIndex(form: form);
    if (index == -1) return;
    formList[index].isAsset = selected;
    formList.refresh();
  }

  void setSelectedVisit({required selected, required CompanyFormEntity form}) {
    final index = _returnIndex(form: form);
    if (index == -1) return;
    formList[index].isVisit = selected;
    formList.refresh();
  }

  int _returnIndex({required CompanyFormEntity form}) {
    return formList.indexOf(form);
  }

  void onRemoveForm(CompanyFormEntity form) {
    formList.removeWhere((element) => element.uniqueId == form.uniqueId);
    formList.refresh();
  }

  @override
  void onInit() {
    super.onInit();
    editTradeController.text = '';
    loadItems();

    editRuleNameController.addListener(() {
      handleTouchOutside();
      editRuleName.value = editRuleNameController.text;
      _updateAddButtonState();
    });

    ever(selectedTradeTags, (_) => _updateAddButtonState());
    ever(selectedJobTypeTags, (_) => _updateAddButtonState());
    ever(selectedAssetClassTags, (_) => _updateAddButtonState());
    ever(isAssetVisible, (_) => _updateAddButtonState());
  }

  TextEditingController getSearchController(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      return searchTradeController;
    } else if (fieldKey == FieldKey.jobType) {
      return searchJobTypeController;
    } else {
      return searchAssetClassController;
    }
  }

  void clearSelectedTagsByKey(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      selectedTradeTags.clear();
    } else if (fieldKey == FieldKey.jobType) {
      selectedJobTypeTags.clear();
    } else {
      selectedAssetClassTags.clear();
    }
  }

  RxBool getDropDownState(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      return isDropdownTradeOpen;
    } else if (fieldKey == FieldKey.jobType) {
      return isDropdownJobTypeOpen;
    } else {
      return isAssetDropDownOpen;
    }
  }

  RxList<DropDownItem> getSelectedTagsByKey(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      return selectedTradeTags;
    } else if (fieldKey == FieldKey.jobType) {
      return selectedJobTypeTags;
    } else {
      return selectedAssetClassTags;
    }
  }

  bool isSelected(DropDownItem item, FieldKey fieldKey) {
    switch (fieldKey) {
      case FieldKey.trade:
        return selectedTradeIDs.contains(item.id.toString());
      case FieldKey.jobType:
        return selectedJobTypeIDs.contains(item.id.toString());
      case FieldKey.asset:
        return selectedAssetClassIDs.contains(item.id.toString());
      default:
        return false;
    }
  }

  void setOffAnotherDropDown(FieldKey fieldKey) {
    _closeAllDropdownsExcept(fieldKey);
  }

  void handleTouchOutside() {
    OverlayManager().overlayDropDownWidget.removeOverlay();
    _closeAllDropdowns();
  }

  void _closeAllDropdownsExcept(FieldKey fieldKey) {
    final Map<FieldKey, RxBool> dropdownMap = _getDropdownMap();
    dropdownMap.forEach((key, dropdown) {
      if (key != fieldKey) {
        dropdown.value = false;
      }
    });
  }

  void _closeAllDropdowns() {
    final Map<FieldKey, RxBool> dropdownMap = _getDropdownMap();
    bool anyDropdownOpen = dropdownMap.values.any((dropdown) => dropdown.value);
    if (anyDropdownOpen) {
      dropdownMap.forEach((key, dropdown) {
        dropdown.value = false;
      });
    }
  }

  // Utility method to return the dropdown map
  Map<FieldKey, RxBool> _getDropdownMap() {
    return {
      FieldKey.trade: isDropdownTradeOpen,
      FieldKey.jobType: isDropdownJobTypeOpen,
      FieldKey.asset: isAssetDropDownOpen,
      FieldKey.customer: isDropdownCustomerOpen,
      FieldKey.site: isDropDownSiteOpen,
    };
  }

  Future<void> getTradesList(String searchFilter) async {
    try {
      final List<TradeEntity> response =
          await searchTradeUseCase.execute(searchFilter);
      _dropDownListTrades.clear();
      for (var item in response) {
        _dropDownListTrades.add(
          DropDownItem<TradeEntity>(
            id: item.uniqueId ?? "",
            title: item.name ?? "",
            model: item,
          ),
        );
      }
    } catch (e) {
      errorMessage.value = 'Failed to load trades: $e';
    }
  }

  Future<void> getJobTypesList(String search) async {
    try {
      final List<JobTypeEntity> response =
          await searchJobTypesUseCase.execute(search);
      _dropDownJobTypesList.clear();
      for (var item in response) {
        _dropDownJobTypesList.add(
          DropDownItem<JobTypeEntity>(
            id: item.uniqueId ?? "",
            title: item.name ?? "",
            model: item,
          ),
        );
      }
    } catch (e) {
      errorMessage.value = 'Failed to load job types: $e';
    }
  }

  Future<void> getCustomerList(String search) async {
    try {
      final List<CustomerEntity> response = await searchCustomerUseCase.execute(
          GetCustomerParams(searchFilter: search, siteId: selectedSiteId));
      _dropdownListCustomer.clear();
      for (var item in response) {
        _dropdownListCustomer.add(
          DropDownItem<CustomerEntity>(
            id: item.id.toString(),
            title: item.name,
            model: item,
          ),
        );
      }
    } catch (e) {
      errorMessage.value = 'Failed to load customers: $e';
    }
  }

  Future<void> getSites(String search) async {
    try {
      _showLoadingIndicator();
      GetSitesUseCaseParams params = GetSitesUseCaseParams(
        searchFilter: search,
        customerId: selectedCustomerId,
      );
      final List<SiteEntity> response = await searchSiteUseCase.execute(params);
      _dropDownListForSite.clear();
      for (var item in response) {
        _dropDownListForSite.add(
          DropDownItem<SiteEntity>(
            id: item.id.toString(),
            title: item.name ?? "",
            model: item,
          ),
        );
      }
      hideLoadingIndicator();
    } catch (e) {
      hideLoadingIndicator();
      errorMessage.value = 'Failed to load sites: $e';
    }
  }

  Future<void> getAssetClasList(String search) async {
    try {
      final List<AssetClassEntity> response =
          await searchAssetClassUseCase.execute(search);
      _dropDownListAssetClass.clear();
      for (var item in response) {
        _dropDownListAssetClass.add(
          DropDownItem<AssetClassEntity>(
            id: item.uniqueId ?? "",
            title: item.name ?? "",
            model: item,
          ),
        );
      }
    } catch (e) {
      errorMessage.value = 'Failed to load asset classes: $e';
    }
  }

  void validateRuleName() {
    if (editRuleName.value.isEmpty) {
      isRuleNameError.value = true;
      return;
    }
    isRuleNameError.value = false;
  }

  void _updateAddButtonState() {
    isEnableAddButton.value = !isRuleNameError.value &&
        editRuleName.value.isNotEmpty &&
        (isAssetVisible.value
            ? selectedAssetClassTags.isNotEmpty
            : (selectedTradeTags.isNotEmpty || selectedJobTypeTags.isNotEmpty));
  }

  RadioOption getSelectedOption() {
    if (isAssetVisible.value) {
      return RadioOption.assignAssetToJob;
    } else {
      return RadioOption.logJob;
    }
  }

  void updateSelection(RadioOption radioSelect) {
    if (radioSelect == RadioOption.logJob) {
      isAssetVisible.value = false;
    } else {
      isAssetVisible.value = true;
    }
    handleTouchOutside();
  }

  void onPress() {
    editRuleNameController.clear();
    validateRuleName();
    handleTouchOutside();
  }

  /// Add / Remove show on
  void updateShowOn(
      CompanyFormEntity form, ShowOnEntity showOn, bool isDelete) {
    final formIndex = formList.indexOf(form);
    if (formList[formIndex].showOnEntities == null) {
      formList[formIndex].showOnEntities = [];
    }
    if (isDelete) {
      formList[formIndex].showOnEntities?.removeWhere((e) => e.id == showOn.id);
    } else {
      formList[formIndex].showOnEntities?.add(showOn);
    }
    formList.refresh();
  }

  Future<void> addRule(OnAddRuleSuccess callback) async {
    _showLoadingIndicator();
    try {
      final response = await addRuleUseCase.execute(RuleRequest(
        name: editRuleNameController.text.toString(),
        jobTypeIds: selectedJobTypeTags
            .map((tag) => (tag.model as JobTypeEntity).id)
            .whereType<int>()
            .toList(),
        assetClassId: selectedAssetClassTags
            .map((tag) => (tag.model as AssetClassEntity).id)
            .whereType<int>()
            .toList(),
        tradeGuids: selectedTradeTags
            .map((tag) => (tag.model as TradeEntity).uniqueId)
            .whereType<String>()
            .toList(),
        customerId: selectedCustomerId.isNotEmpty
            ? int.parse(selectedCustomerId)
            : null,
        siteId: selectedSiteId.isNotEmpty ? int.parse(selectedSiteId) : null,
        forms: formList
            .map((form) => CompanyFormRequest(
                  formId: form.formId,
                  isRequiredOnAsset: form.isAsset,
                  isRequiredOnVisit: form.isVisit,
                  showOns:
                      form.showOnEntities?.map((showOn) => showOn.id).toList(),
                ))
            .toList(),
      ));

      callback(response);
      resetAllFields(true);
      _closeAllDropdowns();
      _hideLoadingIndicator();
    } catch (e) {
      _hideLoadingIndicator();
      e.printError();
    }
  }

  void resetAllFields(bool isAddSuccess) {
    // Clear Rule Name
    editRuleNameController.clear();

    // Clear JobTypes
    selectedJobTypeTags.clear();
    selectedJobTypeIDs.clear();

    // Clear AssetClass
    selectedAssetClassTags.clear();
    selectedAssetClassIDs.clear();

    // Clear Trades
    selectedTradeTags.clear();
    selectedTradeIDs.clear();

    // Clear Customer
    selectedCustomerId = '';
    selectedCustomerName.value = '';

    // Clear Site
    selectedSiteId = '';
    selectedSiteName.value = '';

    // Clear list form
    formList.value = List.empty();

    // Clear error msg
    errorMessage.value = '';

    if (isAddSuccess) {
      isAssetVisible.value = false;
    }

    //
    handleTouchOutside();
  }

  void onMultipleSelectField(
      DropDownItem item, bool isChecked, FieldKey fieldKey) {
    if (isChecked) {
      _addTag(item, fieldKey);
    } else {
      _removeTag(item, fieldKey);
    }
  }

  void _addTag(DropDownItem item, FieldKey fieldKey) {
    final id = item.id.toString();

    switch (fieldKey) {
      case FieldKey.trade:
        selectedTradeIDs.add(id);
        selectedTradeTags.add(item);
        break;
      case FieldKey.jobType:
        selectedJobTypeIDs.add(id);
        selectedJobTypeTags.add(item);
        break;
      case FieldKey.asset:
        selectedAssetClassIDs.add(id);
        selectedAssetClassTags.add(item);
        break;
      case FieldKey.customer:
      case FieldKey.site:
        break;
    }
  }

  void _removeTag(DropDownItem item, FieldKey fieldKey) {
    final id = item.id.toString();

    switch (fieldKey) {
      case FieldKey.trade:
        selectedTradeTags.removeWhere((tag) => tag.id == item.id);
        selectedTradeIDs.remove(id);
        break;
      case FieldKey.jobType:
        selectedJobTypeTags.removeWhere((tag) => tag.id == item.id);
        selectedJobTypeIDs.remove(id);
        break;
      case FieldKey.asset:
        selectedAssetClassTags.removeWhere((tag) => tag.id == item.id);
        selectedAssetClassIDs.remove(id);
        break;
      case FieldKey.customer:
      case FieldKey.site:
        break;
    }
  }

  void selectTag(DropDownItem item, FieldKey fieldKey) {
    _removeTag(item, fieldKey);
  }

  void onClearSingleOption(FieldKey key) {
    if (key == FieldKey.customer) {
      // Clear Customer
      selectedCustomerId = '';
      selectedCustomerName.value = '';
      selectedSiteId = '';
      selectedSiteName.value = '';
      getSites('');
    } else {
      // Clear Site
      selectedSiteId = '';
      selectedSiteName.value = '';

      if (selectedCustomerId.isEmpty) {
        getCustomerList('');
      }
    }
  }

  void onSingleChoiceSelected(FieldKey fieldKey, DropDownItem dropDownItem) {
    if (fieldKey == FieldKey.customer) {
      selectedCustomerId = dropDownItem.id.toString();
      selectedCustomerName.value = dropDownItem.title.toString();
      getSites("");
    } else {
      selectedSiteId = dropDownItem.id.toString();
      selectedSiteName.value = dropDownItem.title.toString();

      if (selectedCustomerId.isEmpty) {
        final customerId = (dropDownItem.model as SiteEntity).customerId;
        if (customerId != null) {
          getCustomerByCustomerId(customerId.toString());
        }
      }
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

  Future<void> getCustomerByCustomerId(String customerId) async {
    try {
      _showLoadingIndicator();
      final customerFromSite =
          await getCustomerByCustomerIdUseCase.execute(customerId);
      selectedCustomerId = customerFromSite.id.toString();
      selectedCustomerName.value = customerFromSite.name.toString();
      _hideLoadingIndicator();
    } catch (e) {
      _hideLoadingIndicator();
      errorMessage.value = 'Failed to load trades: $e';
    }
  }

  @override
  void onClose() {
    editTradeController.dispose();
    editRuleNameController.dispose();
    searchTradeController.dispose();
    searchJobTypeController.dispose();
    searchAssetClassController.dispose();
    handleTouchOutside();
    super.onClose();
  }
}

typedef OnAddRuleSuccess = Function(form_rules.FormRulesEntity);
