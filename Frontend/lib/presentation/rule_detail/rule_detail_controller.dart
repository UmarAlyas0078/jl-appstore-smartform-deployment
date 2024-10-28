import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/domain/entity/rule_entity.dart';

import '../../app/config/app_enum.dart';
import '../../di/client_module.dart';
import '../../domain/entity/asset_class_entity.dart';
import '../../domain/entity/company_form_entity.dart';
import '../../domain/entity/job_type_entity.dart';
import '../../domain/entity/trade_entity.dart';
import '../custom_widget/overlay_manager.dart';
import '../custom_widget/radio_group_select.dart';
import '../model/drop_down_item.dart';
import '../widgets/indicator/loading_indicator_widget.dart';

class RuleDetailController extends GetxController with ClientModule {
  final isAssetVisible = false.obs;
  final TextEditingController editRuleNameController = TextEditingController();
  var editRuleName = ''.obs;

  final isAssetClassEmpty = false.obs;
  bool isTradeOpen = false;

  final isRuleNameError = false.obs;
  final errorMessage = ''.obs;
  final selectedCustomer = ''.obs;
  final selectedSite = ''.obs;
  final selectedJobType = ''.obs;
  final selectedTrade = ''.obs;

  RxBool isDropdownCustomerOpen = false.obs;
  RxBool isDropDownSiteOpen = false.obs;

  final isEnableAddButton = false.obs;

  RxList<String> selectedItemsRx = <String>[].obs;

  final TextEditingController editTradeController = TextEditingController();
  var selectedItems = <String>[].obs; // List to store selected items
  var searchQuery = ''.obs; // Observable for the search query
  var isLoading = false.obs;
  var dropDownIcon = false.obs;

  /// rule
  var ruleDetail = Rxn<RuleEntity>();
  var ruleDetailCopied = const RuleEntity();

  /// form
  var formList = RxList<CompanyFormEntity>();

  final RxList<DropDownItem<JobTypeEntity>> _mockingDropDownForTrade =
      <DropDownItem<JobTypeEntity>>[].obs;

  final RxList<DropDownItem<JobTypeEntity>> _mockingDropDownForJobTypes =
      <DropDownItem<JobTypeEntity>>[].obs;

  final RxList<DropDownItem<AssetClassEntity>> _mockingDropDownForAssetClass =
      <DropDownItem<AssetClassEntity>>[].obs;

  RxList<DropDownItem> getMockingDropDownByFieldKey(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      return _mockingDropDownForTrade;
    } else if (fieldKey == FieldKey.jobType) {
      return _mockingDropDownForJobTypes;
    } else {
      return _mockingDropDownForAssetClass;
    }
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

  void toggleItemSelection(String item) {
    if (selectedItems.contains(item)) {
      selectedItems.remove(item);
    } else {
      selectedItems.add(item);
    }
    // Update the TextField content with selected items
    editTradeController.text = selectedItems.join(', ');
  }

  void onAddForm(List<CompanyFormEntity> forms) {
    formList.addAll(forms);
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
  void onInit() async {
    super.onInit();
    await _getRuleDetail();
    await _setupRuleData();

    editTradeController.text = '';
    editRuleNameController.addListener(() {
      editRuleName.value = editRuleNameController.text;
      _updateAddButtonState();
    });

    // Use ever to observe changes in selectedTrade and selectedJobType
    ever(selectedTrade, (_) => _updateAddButtonState());
    ever(selectedJobType, (_) => _updateAddButtonState());
  }

  Future<void> _getRuleDetail() async {
    ruleDetail.value = RuleEntity(
      id: 0,
      name: 'Rule 09',
      customerId: 001,
      customerName: 'Customer name',
      siteId: 001,
      siteName: 'Site name',
      assetClassId: 001,
      assetClassName: 'Asset class name',
      jobTypes: [
        JobTypeEntity(
          id: 001,
          name: 'Type 01',
          uniqueId: '001',
        ),
        JobTypeEntity(
          id: 002,
          name: 'Type 02',
          uniqueId: '002',
        ),
      ],
      trades: [
        JobTypeEntity(
          id: 001,
          name: 'Trade 01',
          uniqueId: '001',
        ),
        JobTypeEntity(
          id: 002,
          name: 'Trade 02',
          uniqueId: '002',
        ),
      ],
      forms: [
        CompanyFormEntity(
            formId: 0,
            name: 'CD51 Asset Information',
            industry: 'Air Conditioning & Refrigerator',
            isAsset: false,
            isVisit: false,
            type: 'Assets / Visit',
            showOnEntities: [
              ShowOnEntity(id: 0, name: 'Accept'),
              ShowOnEntity(id: 1, name: 'Travel'),
            ]),
        CompanyFormEntity(
            formId: 0,
            name: 'CD51 Asset Information',
            industry: 'Air Conditioning & Refrigerator',
            isAsset: false,
            isVisit: false,
            type: 'Assets / Visit',
            showOnEntities: [
              ShowOnEntity(id: 0, name: 'Accept'),
              ShowOnEntity(id: 1, name: 'Travel'),
            ])
      ],
    );
  }

  Future<void> _setupRuleData() async {
    /// Rule name
    editRuleNameController.text = ruleDetail.value?.name ?? '';
    if (_mockingDropDownForTrade.isEmpty) {
      _mockingDropDownForTrade.addAll(ruleDetail.value!.trades!
          .map((e) => DropDownItem<JobTypeEntity>(
              id: e.uniqueId ?? "", title: e.name ?? '', model: e))
          .toList());

      /// Set selected trades
      // getSelectedTagsByKey(FieldKey.trade).addAll(ruleDetail.value!.trades!
      //     .map(
      //         (e) => DropDownItem<JobTypeEntity>(id: '', title: e.name ?? '', model: e))
      //     .toList());
    }

    if (_mockingDropDownForJobTypes.isEmpty) {
      _mockingDropDownForJobTypes.addAll(ruleDetail.value!.jobTypes!
          .map((e) => DropDownItem<JobTypeEntity>(
              id: e.uniqueId ?? "", title: e.name ?? '', model: e))
          .toList());

      // /// Set selected job type
      // getSelectedTagsByKey(FieldKey.jobType).addAll(ruleDetail.value!.jobTypes!
      //     .map(
      //         (e) => DropDownItem<JobTypeEntity>(id: '',title: e.name ?? '', model: e))
      //     .toList());
    }

    /// Set selected assets class

    ///
    if (_mockingDropDownForAssetClass.isEmpty) {
      var user1 = AssetClassEntity(id: 1, name: "Asset 1", uniqueId: "");
      var user2 = AssetClassEntity(id: 2, name: "Asset 2", uniqueId: "");

      _mockingDropDownForAssetClass.addAll([
        DropDownItem<AssetClassEntity>(
            id: user1.uniqueId.toString(), title: "Asset 1", model: user1),
        DropDownItem<AssetClassEntity>(
            id: user1.uniqueId.toString(), title: "Asset 2", model: user2),
      ]);
    }

    /// Check if
    /// Action
    /// jobs form
    formList.assignAll(ruleDetail.value?.forms ?? []);
  }

  bool detectHasChange() {
    return ruleDetailCopied != ruleDetail.value;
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
    };
  }

  void _updateAddButtonState() {
    isEnableAddButton.value = selectedTrade.value.isNotEmpty &&
        selectedJobType.value.isNotEmpty &&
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

  @override
  void onClose() {
    editRuleNameController.dispose();
    editTradeController.dispose();
    super.onClose();
  }

}
