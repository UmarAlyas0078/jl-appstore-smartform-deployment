import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/presentation/add_rule/add_form/add_form_controller.dart';
import 'package:smart_form_deployment/presentation/custom_widget/radio_group_select.dart';

import '../../di/client_module.dart';

class AddRuleController extends GetxController with ClientModule {
  final isAssetVisible = false.obs;
  final TextEditingController editRuleNameController = TextEditingController();
  var editRuleName = ''.obs; // Reactive variable for editing rule name

  final isAssetClassEmpty = false.obs;
  bool isTradeOpen = false;

  final isRuleNameError = false.obs;
  final errorMessage = ''.obs;
  final selectedCustomer = ''.obs;
  final selectedSite = ''.obs;
  final selectedJobType = ''.obs;
  final selectedTrade = ''.obs;
  final selectedAsset = ''.obs;

  final isDropdownCustomerOpen = false.obs;
  final isDropDownSiteOpen = false.obs;
  final isDropdownTrade = false.obs;
  final isDropdownJob = false.obs;
  final isAssetDropDown = false.obs;

  final isEnableAddButton = false.obs;

  RxList<String> selectedItemsRx = <String>[].obs;

  final TextEditingController editTradeController = TextEditingController();
  var selectedItems = <String>[].obs; // List to store selected items
  var searchQuery = ''.obs; // Observable for the search query
  var isLoading = false.obs;
  var dropDownIcon = false.obs;

  /// form
  var formList = RxList<FormModel>();

  void toggleItemSelection(String item) {
    if (selectedItems.contains(item)) {
      selectedItems.remove(item);
    } else {
      selectedItems.add(item);
    }
    // Update the TextField content with selected items
    editTradeController.text = selectedItems.join(', ');
  }

  @override
  void onInit() {
    super.onInit();
    editTradeController.text = '';
    // Listen to changes in the TextEditingController and update the reactive variable
    editRuleNameController.addListener(() {
      editRuleName.value = editRuleNameController.text;
      _updateAddButtonState();
    });

    // Use ever to observe changes in selectedTrade and selectedJobType
    ever(selectedTrade, (_) => _updateAddButtonState());
    ever(selectedJobType, (_) => _updateAddButtonState());
  }

  void _updateAddButtonState() {
    isEnableAddButton.value = selectedTrade.value.isNotEmpty &&
        selectedJobType.value.isNotEmpty &&
        editRuleName.value.isNotEmpty &&
        errorMessage.value.isEmpty;
  }

  void updateIconDropDown(FieldKey key) {
    final dropdownStates = {
      FieldKey.customer: [
        isDropDownSiteOpen,
        isDropdownTrade,
        isDropdownJob,
      ],
      FieldKey.site: [
        isDropdownCustomerOpen,
        isDropdownTrade,
        isDropdownJob,
      ],
      FieldKey.jobType: [
        isDropdownCustomerOpen,
        isDropdownTrade,
        isDropDownSiteOpen,
      ],
      FieldKey.trade: [
        isDropdownCustomerOpen,
        isDropdownJob,
        isDropDownSiteOpen,
      ],
    };

    if (dropdownStates.containsKey(key)) {
      for (var dropdown in dropdownStates[key]!) {
        dropdown.value = false;
      }
    }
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
  void onClose() {
    editRuleNameController.dispose();
    super.onClose();
  }
}

enum FieldKey { customer, site, asset, jobType, trade }
