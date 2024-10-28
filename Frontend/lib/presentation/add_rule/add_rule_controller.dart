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
  var searchQuery = ''.obs; // Observable for the search query
  var isLoading = false.obs;
  var dropDownIcon = false.obs;

  /// form
  var formList = RxList<CompanyFormEntity>();

  final RxList<DropDownItem<TradeEntity>> _mockingDropDownForTrade =
      <DropDownItem<TradeEntity>>[].obs;

  final RxList<DropDownItem<JobTypeEntity>> _mockingDropDownForJobTypes =
      <DropDownItem<JobTypeEntity>>[].obs;

  final RxList<DropDownItem<AssetClassEntity>> _mockingDropDownForAssetClass =
      <DropDownItem<AssetClassEntity>>[].obs;

  final RxList<DropDownItem<CustomerEntity>> _mockingDropDownForCustomers =
      <DropDownItem<CustomerEntity>>[].obs;

  final RxList<DropDownItem<SiteEntity>> _mockingDropDownForSite =
      <DropDownItem<SiteEntity>>[].obs;

  RxList<DropDownItem> getMockingDropDownByFieldKey(FieldKey fieldKey) {
    if (fieldKey == FieldKey.trade) {
      return _mockingDropDownForTrade;
    } else if (fieldKey == FieldKey.jobType) {
      return _mockingDropDownForJobTypes;
    } else if (fieldKey == FieldKey.asset) {
      return _mockingDropDownForAssetClass;
    } else if (fieldKey == FieldKey.customer) {
      return _mockingDropDownForCustomers;
    } else {
      return _mockingDropDownForSite;
    }
  }

  void loadItems() {
    if (_mockingDropDownForTrade.isEmpty) {
      var user1 = TradeEntity(id: 1, name: "Trade1", uniqueId: "");
      var user2 = TradeEntity(id: 2, name: "Trade2", uniqueId: "");

      _mockingDropDownForTrade.addAll([
        DropDownItem<TradeEntity>(title: "Trade 1", model: user1),
        DropDownItem<TradeEntity>(title: "Trade 2", model: user2),
      ]);
    }

    if (_mockingDropDownForJobTypes.isEmpty) {
      var user1 = JobTypeEntity(id: 1, name: "JobType1", uniqueId: "");
      var user2 = JobTypeEntity(id: 2, name: "JobType2", uniqueId: "");

      _mockingDropDownForJobTypes.addAll([
        DropDownItem<JobTypeEntity>(title: "JobType1", model: user1),
        DropDownItem<JobTypeEntity>(title: "JobType2", model: user2),
      ]);
    }

    if (_mockingDropDownForAssetClass.isEmpty) {
      var user1 = AssetClassEntity(id: 1, name: "Asset 1", uniqueId: "");
      var user2 = AssetClassEntity(id: 2, name: "Asset 2", uniqueId: "");

      _mockingDropDownForAssetClass.addAll([
        DropDownItem<AssetClassEntity>(title: "Asset 1", model: user1),
        DropDownItem<AssetClassEntity>(title: "Asset 2", model: user2),
      ]);
    }

    if (_mockingDropDownForCustomers.isEmpty) {
      var user1 = CustomerEntity(
        id: 1,
        customerId: "CUST-001",
        customerName: "Acme Corporation",
        address1: "123 Main Street",
        address2: "Suite 400",
        address3: "Business Park",
        address4: "City Center",
        postCode: "12345",
        contact: "Jane Smith",
        emailAddress: "jane.smith@acmecorp.com",
        telephone: "+1-555-123-4567",
        accountManagerId: 101,
        accountManagerName: "John Doe",
        jobOrderNumberMandatory: true,
        fcLibraryId: 201,
        impactJobPriority: false,
      );
      var user2 = CustomerEntity(
        id: 2,
        customerId: "CUST-001",
        customerName: "Me Corporation",
        address1: "123 Main Street",
        address2: "Suite 400",
        address3: "Business Park",
        address4: "City Center",
        postCode: "12345",
        contact: "Jane Smith",
        emailAddress: "jane.smith@acmecorp.com",
        telephone: "+1-555-123-4567",
        accountManagerId: 101,
        accountManagerName: "John Doe",
        jobOrderNumberMandatory: true,
        fcLibraryId: 201,
        impactJobPriority: false,
      );

      _mockingDropDownForCustomers.addAll([
        DropDownItem<CustomerEntity>(
            title: user1.customerName ?? "", model: user1),
        DropDownItem<CustomerEntity>(
            title: user2.customerName ?? "", model: user2),
      ]);
    }

    if (_mockingDropDownForSite.isEmpty) {
      var user1 = SiteEntity(
        id: 1,
        name: "Main Office",
        contact: "John Doe",
        telephone: "+1-555-987-6543",
        isOrderNumberMandatory: true,
        customerAutoId: 1001,
        customerId: "CUST-001",
        customerStringId: "CUST-STR-001",
        customer: "Acme Corporation",
        emailAddress: "contact@acmecorp.com",
        impactJobPriority: false,
        fcLibraryId: 3001,
        priorityId: 2,
        priorityStringId: "PRI-002",
        priorityDescription: "High Priority",
        customerPriorityId: 3,
        accountManagerId: 201,
        accountManagerName: "Jane Smith",
        customerPriorityStringId: "CUST-PRI-003",
        customerPriorityDescription: "Urgent",
        address1: "456 Industrial Road",
        address2: "Building 7",
        address3: "Business District",
        address4: "Suite 1200",
        postCode: "67890",
        description: "Main operational site for the company.",
        jobOrderNumberMandatory: true,
      );

      _mockingDropDownForSite.addAll([
        DropDownItem<SiteEntity>(title: "Main Office", model: user1),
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

  void onAddForm(List<CompanyFormEntity> forms) {
    formList.assignAll(forms);
  }

  void onRemoveShowOn(CompanyFormEntity form, ShowOnEntity showOn) {
    final formIndex = formList.indexOf(form);
    formList[formIndex].showOnEntities?.remove(showOn);
    formList.refresh();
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
