import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/presentation/custom_widget/radio_group_select.dart';
import 'package:smart_form_deployment/presentation/model/drop_down_item.dart';
import 'package:uuid/uuid.dart';

import '../../di/client_module.dart';
import '../custom_widget/overlay_manager.dart';
import 'add_form/add_form_controller.dart';

class AddRuleController extends GetxController with ClientModule {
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

  /// form
  var formList = RxList<FormModel>();

  final RxList<DropDownItem<User>> dropdownItems = <DropDownItem<User>>[].obs;

  void loadItems() {
    if (dropdownItems.isEmpty) {
      var user1 = User("1", "John Doe");
      var user2 = User("2", "Jane Smith");

      dropdownItems.addAll([
        DropDownItem<User>(title: "User 1", model: user1),
        DropDownItem<User>(title: "User 2", model: user2),
      ]);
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

  void onAddForm(List<FormModel> forms) {
    formList.assignAll(forms);
  }

  void setSelectedAssets({required selected, required FormModel form}) {
    final index = _returnIndex(form: form);
    if (index == -1) return;
    formList[index].requiredAsset = selected;
    formList.refresh();
  }

  void setSelectedVisit({required selected, required FormModel form}) {
    final index = _returnIndex(form: form);
    if (index == -1) return;
    formList[index].requiredVisit = selected;
    formList.refresh();
  }

  int _returnIndex({required FormModel form}) {
    return formList.indexOf(form);
  }

  void onRemoveForm(FormModel form) {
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
    ever(selectedTrade, (_) => _updateAddButtonState());
    ever(selectedJobType, (_) => _updateAddButtonState());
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
        if (kDebugMode) {
          print(
              "IS contains or not: ${item.hashCode} ${selectedTradeTags.contains(item)} ${selectedTradeTags.length}");
        }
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

enum FieldKey { customer, site, asset, jobType, trade }
