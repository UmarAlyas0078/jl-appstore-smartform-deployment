import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/data/api/request/rule_request.dart';
import 'package:smart_form_deployment/domain/entity/asset_class_entity.dart';
import 'package:smart_form_deployment/domain/entity/customer_entity.dart';
import 'package:smart_form_deployment/domain/entity/job_type_entity.dart';
import 'package:smart_form_deployment/domain/entity/site_entity.dart';
import 'package:smart_form_deployment/domain/entity/trade_entity.dart';
import 'package:smart_form_deployment/domain/entity/user_detail_entity.dart';
import 'package:smart_form_deployment/domain/usecase/add_rule_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_asset_class_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_customer_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_job_types_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_site_use_case.dart';
import 'package:smart_form_deployment/domain/usecase/search_trade_use_case.dart';
import 'package:smart_form_deployment/presentation/custom_widget/radio_group_select.dart';
import 'package:smart_form_deployment/presentation/model/drop_down_item.dart';

import '../../app/config/app_enum.dart';
import '../../di/client_module.dart';
import '../../domain/entity/company_form_entity.dart';
import '../custom_widget/overlay_manager.dart';

class AddRuleController extends GetxController with ClientModule {
  AddRuleController({
    required this.searchAssetClassUseCase,
    required this.searchCustomerUseCase,
    required this.searchSiteUseCase,
    required this.searchTradeUseCase,
    required this.searchJobTypesUseCase,
    required this.addRuleUseCase,
  });

  final SearchAssetClassUseCase searchAssetClassUseCase;
  final SearchCustomerUseCase searchCustomerUseCase;
  final SearchSiteUseCase searchSiteUseCase;
  final SearchTradeUseCase searchTradeUseCase;
  final SearchJobTypesUseCase searchJobTypesUseCase;
  final AddRuleUseCase addRuleUseCase;

  final isAssetVisible = false.obs;
  final TextEditingController editRuleNameController = TextEditingController();
  var editRuleName = ''.obs;

  final isAssetClassEmpty = false.obs;
  bool isTradeOpen = false;

  final isRuleNameError = false.obs;
  final errorMessage = ''.obs;
  final selectedCustomer = ''.obs;
  final selectedSite = ''.obs;

  RxBool isDropdownCustomerOpen = false.obs;
  RxBool isDropDownSiteOpen = false.obs;

  final isEnableAddButton = false.obs;

  RxList<String> selectedItemsRx = <String>[].obs;

  final TextEditingController editTradeController = TextEditingController();
  var selectedItems = <String>[].obs; // List to store selected items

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

  void loadItems() {
    getTradesList();
    getJobTypesList();
    getCustomerList();
    getSites();
    getAssetClasList();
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
    formList.assignAll(forms);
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
    formList.remove(form);
    formList.refresh();
  }

  @override
  void onInit() {
    super.onInit();
    editTradeController.text = '';
    editRuleNameController.addListener(() {
      editRuleName.value = editRuleNameController.text;
      _updateAddButtonState();
    });

    // Use ever to observe changes in selectedTrade and selectedJobType
    ever(selectedTradeTags, (_) => _updateAddButtonState());
    ever(selectedJobTypeTags, (_) => _updateAddButtonState());
    loadItems();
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
        return selectedTradeTags.contains(item);
      case FieldKey.jobType:
        return selectedJobTypeTags.contains(item);
      case FieldKey.asset:
        return selectedAssetClassTags.contains(item);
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
      FieldKey.site: isDropDownSiteOpen,
      FieldKey.customer: isDropdownCustomerOpen,
      FieldKey.asset: isAssetDropDownOpen,
    };
  }

  void _updateAddButtonState() {
    isEnableAddButton.value = selectedTradeTags.isNotEmpty &&
        selectedJobTypeTags.isNotEmpty &&
        editRuleName.value.isNotEmpty &&
        errorMessage.value.isEmpty;
  }

  void validateRuleName() {
    String text = editRuleNameController.text;

    if (text.isEmpty) {
      isRuleNameError.value = true;
      errorMessage.value = 'This field is required.';
    } else if (text.length > 255) {
      isRuleNameError.value = true;
      errorMessage.value = 'The maximum character limit is 255.';
    } else {
      isRuleNameError.value = false;
      errorMessage.value = '';
    }
  }

  void updateSelection(RadioOption radioSelect) {
    if (radioSelect == RadioOption.logJob) {
      isAssetVisible.value = false;
    } else {
      isAssetVisible.value = true;
    }
  }

  void onPress() {
    editRuleNameController.clear();
    validateRuleName();
  }

  Future<void> getTradesList() async {
    final List<TradeEntity> response = await searchTradeUseCase
        .execute(null); // Assuming response is a List<TradeEntity>

    if (response.isNotEmpty) {
      _dropDownListTrades.clear();
      for (var trade in response) {
        _dropDownListTrades.add(
          DropDownItem<TradeEntity>(
            title: trade.name ?? "",
            model: trade,
          ),
        );
      }
    }
  }

  Future<void> getJobTypesList() async {
    final List<JobTypeEntity> response =
        await searchJobTypesUseCase.execute(null);

    if (response.isNotEmpty) {
      _dropDownJobTypesList.clear();
      for (var jobTypes in response) {
        _dropDownJobTypesList.add(
          DropDownItem<JobTypeEntity>(
            title: jobTypes.name ?? "",
            model: jobTypes,
          ),
        );
      }
    }
  }

  Future<void> getCustomerList() async {
    final List<CustomerEntity> response =
        await searchCustomerUseCase.execute(null);

    if (response.isNotEmpty) {
      _dropdownListCustomer.clear();
      for (var jobTypes in response) {
        _dropdownListCustomer.add(
          DropDownItem<CustomerEntity>(
            title: jobTypes.name ?? "",
            model: jobTypes,
          ),
        );
      }
    }
  }

  Future<void> getSites() async {
    final List<SiteEntity> response = await searchSiteUseCase.execute(null);

    if (response.isNotEmpty) {
      _dropDownListForSite.clear();
      for (var jobTypes in response) {
        _dropDownListForSite.add(
          DropDownItem<SiteEntity>(
            title: jobTypes.name ?? "",
            model: jobTypes,
          ),
        );
      }
    }
  }

  Future<void> getAssetClasList() async {
    final List<AssetClassEntity> response =
        await searchAssetClassUseCase.execute(null);

    if (response.isNotEmpty) {
      _dropDownListAssetClass.clear();
      for (var jobTypes in response) {
        _dropDownListAssetClass.add(
          DropDownItem<AssetClassEntity>(
            title: jobTypes.name ?? "",
            model: jobTypes,
          ),
        );
      }
    }
  }

  Future<void> addRule() async {
    final tradeGuids =
        selectedTradeTags.map((dropDown) => dropDown.title).toList();
    final jobTypeIds = selectedJobTypeTags
        .map((dropDown) => int.parse(dropDown.title))
        .toList();
    final assetClassId =
        selectedAssetClassTags.map((dropDown) => dropDown.title).toList();

    await addRuleUseCase.execute(RuleRequest(
      name: editRuleName.value,
      siteId: int.parse(selectedSite.value),
      customerId: int.parse(selectedCustomer.value),
      forms: List.empty(),
      tradeGuids: tradeGuids,
      jobTypeIds: jobTypeIds,
      assetClassId: 0,
    ));
  }

  @override
  void onClose() {
    editRuleNameController.dispose();
    editTradeController.dispose();
    super.onClose();
  }
}
